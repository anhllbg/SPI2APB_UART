"""UART ECO steps bundled with the pinned LibreLane image."""
import hashlib
import json
import os
from pathlib import Path

from librelane.common import Path as ViewPath
from librelane.state import DesignFormat
from librelane.steps import Step, StepError, Yosys

__version__ = "1.1.0"
HERE = Path(__file__).resolve().parent


class _UARTStep(Step):
    inputs = [DesignFormat.ODB, DesignFormat.SDC]
    outputs = [DesignFormat.ODB, DesignFormat.DEF, DesignFormat.SDC,
               DesignFormat.NETLIST, DesignFormat.POWERED_NETLIST]
    config_vars = [v for v in Yosys.Synthesis.config_vars if v.name == "VERILOG_FILES"]
    script = ""
    prefix = ""

    def run(self, state_in, **kwargs):
        if self.config["PDK"] != "sky130A":
            raise StepError("UART ECO is verified only for sky130A")
        expected = json.loads((HERE / "rtl_hashes.json").read_text())
        sources = list(self.config["VERILOG_FILES"])
        if len(sources) != len(expected) or {Path(p).name for p in sources} != set(expected):
            raise StepError("UART source list changed; review the ECO targets before rebuilding")
        for source in sources:
            path = Path(source)
            digest = hashlib.sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()
            if digest != expected[path.name]:
                raise StepError(f"RTL changed: {path.name}; review ECO targets before rebuilding")
        liberty = Path(self.config["PDK_ROOT"]) / "sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ss_100C_1v60.lib"
        if not liberty.is_file():
            raise StepError(f"Missing SS liberty: {liberty}")
        env = os.environ.copy()
        env.update({"UART_ECO_INPUT_ODB": str(state_in[DesignFormat.ODB]),
                    "UART_ECO_INPUT_SDC": str(state_in[DesignFormat.SDC]),
                    "UART_ECO_LIBERTY": str(liberty),
                    "UART_ECO_OUTPUT_DIR": self.step_dir})
        self.run_subprocess(["openroad", "-exit", "-no_splash", str(HERE / "eco" / self.script)], env=env)
        views = {}
        for fmt, suffix in ((DesignFormat.ODB, "odb"), (DesignFormat.DEF, "def"),
                            (DesignFormat.SDC, "sdc"), (DesignFormat.NETLIST, "nl.v"),
                            (DesignFormat.POWERED_NETLIST, "pnl.v")):
            path = Path(self.step_dir) / f"{self.prefix}.{suffix}"
            if not path.is_file() or path.stat().st_size == 0:
                raise StepError(f"Missing ECO output: {path}")
            views[fmt] = ViewPath(str(path))
        return views, {}


@Step.factory.register()
class BufferResize(_UARTStep):
    id = "UART.BufferResize"
    name = "UART buffer drive repair"
    script = "buffer_resize.tcl"
    prefix = "eco_buf2"


@Step.factory.register()
class LogicResize(_UARTStep):
    id = "UART.LogicResize"
    name = "UART logic drive repair"
    script = "logic_resize.tcl"
    prefix = "eco_logic"


@Step.factory.register()
class ClockSplit(_UARTStep):
    id = "UART.ClockSplit"
    name = "UART clock fanout repair"
    script = "clock_split.tcl"
    prefix = "clock_eco"


@Step.factory.register()
class PowerAreaSizing(_UARTStep):
    id = "UART.PowerAreaSizing"
    name = "UART clock power and area sizing"
    script = "power_area_sizing.tcl"
    prefix = "ppa_clock"
