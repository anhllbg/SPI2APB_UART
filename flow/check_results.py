"""Fail closed when the required UART physical or GL checks are missing or fail."""
import argparse
import json
import math
from pathlib import Path
import xml.etree.ElementTree as ET

CORNERS = {f"{rc}_{pvt}" for rc in ("min", "nom", "max")
           for pvt in ("tt_025C_1v80", "ss_100C_1v60", "ff_n40C_1v95")}
COUNTERS = (
    "design__max_slew_violation__count", "design__max_cap_violation__count",
    "design__max_fanout_violation__count", "timing__setup_vio__count",
    "timing__hold_vio__count", "magic__drc_error__count",
    "klayout__drc_error__count", "design__lvs_error__count",
    "route__antenna_violation__count",
)
FILTERS = ("MAX_SLEW_VIOLATION_CORNERS", "MAX_CAP_VIOLATION_CORNERS",
           "SETUP_VIOLATION_CORNERS", "HOLD_VIOLATION_CORNERS")


def number(value):
    return (isinstance(value, (int, float)) and not isinstance(value, bool)
            and math.isfinite(value))


def validate(metrics, config):
    errors = []
    for key in COUNTERS:
        value = metrics.get(key)
        if not number(value) or value != 0:
            errors.append(f"{key}: expected 0, got {value!r}")
    for key in ("timing__setup__ws", "timing__hold__ws"):
        value = metrics.get(key)
        if not number(value) or value < 0:
            errors.append(f"{key}: expected finite nonnegative slack, got {value!r}")
    for key, expected in {"CLOCK_PERIOD": 40, "MAX_TRANSITION_CONSTRAINT": 0.75,
                          "MAX_CAPACITANCE_CONSTRAINT": 0.2,
                          "MAX_FANOUT_CONSTRAINT": 10}.items():
        if config.get(key) != expected:
            errors.append(f"{key}: expected {expected}, got {config.get(key)!r}")
    for key in FILTERS:
        if config.get(key) != ["*"]:
            errors.append(f"{key}: expected ['*'], got {config.get(key)!r}")
    corners = config.get("STA_CORNERS")
    if (not isinstance(corners, list) or len(corners) != 9
            or not all(isinstance(c, str) for c in corners) or set(corners) != CORNERS):
        errors.append("STA_CORNERS: expected exactly the nine approved RC/PVT corners")
    for corner in sorted(CORNERS):
        for base in COUNTERS[:5]:
            key = f"{base}__corner:{corner}"
            if not number(metrics.get(key)) or metrics[key] != 0:
                errors.append(f"{key}: expected 0, got {metrics.get(key)!r}")
        for base in ("timing__setup__ws", "timing__hold__ws"):
            key = f"{base}__corner:{corner}"
            if not number(metrics.get(key)) or metrics[key] < 0:
                errors.append(f"{key}: expected finite nonnegative slack, got {metrics.get(key)!r}")
    return errors


def validate_gl(root):
    errors = []
    cases = list(root.iter("testcase"))
    names = {case.get("name") for case in cases}
    required = {"registers_and_spi_errors", "uart_tx_8n1", "uart_rx_8n1"}
    if not required.issubset(names):
        errors.append(f"Missing required GL tests: {sorted(required - names)}")
    if any(next(root.iter(tag), None) is not None for tag in ("failure", "error", "skipped")):
        errors.append("GL results contain failures, errors, or skipped tests")
    gl = {"tests": len(cases), "names": sorted(name for name in names if name)}
    return errors, gl


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run", type=Path)
    parser.add_argument("--gl-results", type=Path)
    args = parser.parse_args()
    run = args.run.resolve()
    metrics = json.loads((run / "final/metrics.json").read_text())
    config = json.loads((run / "resolved.json").read_text())
    errors = validate(metrics, config)
    top = config["DESIGN_NAME"]
    for kind, suffix in (("gds", "gds"), ("lef", "lef"), ("odb", "odb"),
                         ("nl", "nl.v"), ("pnl", "pnl.v"), ("sdc", "sdc")):
        path = run / "final" / kind / f"{top}.{suffix}"
        if not path.is_file() or path.stat().st_size == 0:
            errors.append(f"Missing/empty final view: {path}")
    sta = list(run.glob("*-openroad-stapostpnr"))
    if len(sta) != 1:
        errors.append("Expected one final STA step")
    else:
        for corner in CORNERS:
            report = sta[0] / corner / "checks.rpt"
            if not report.is_file() or report.stat().st_size == 0:
                errors.append(f"Missing corner report: {corner}")
    gl = None
    if args.gl_results is not None:
        root = ET.parse(args.gl_results).getroot()
        gl_errors, gl = validate_gl(root)
        errors.extend(gl_errors)
    result = {"run": str(run), "passed": not errors, "errors": errors,
              "metrics": {key: metrics.get(key) for key in COUNTERS},
              "setup_ws_ns": metrics.get("timing__setup__ws"),
              "hold_ws_ns": metrics.get("timing__hold__ws"), "gl": gl}
    target = run / ("verified_with_gl.json" if gl is not None else "verified_physical.json")
    target.write_text(json.dumps(result, indent=2, allow_nan=False) + "\n")
    print(json.dumps(result, indent=2, allow_nan=False))
    raise SystemExit(0 if not errors else 1)


if __name__ == "__main__":
    main()
