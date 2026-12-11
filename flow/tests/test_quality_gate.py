import copy
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from check_results import validate, validate_gl
import xml.etree.ElementTree as ET


def fixture():
    corners = [f"{rc}_{pvt}" for rc in ("nom", "min", "max")
               for pvt in ("tt_025C_1v80", "ss_100C_1v60", "ff_n40C_1v95")]
    config = {"CLOCK_PERIOD": 40, "MAX_TRANSITION_CONSTRAINT": 0.75,
              "MAX_CAPACITANCE_CONSTRAINT": 0.2, "MAX_FANOUT_CONSTRAINT": 10,
              "STA_CORNERS": corners}
    for key in ("MAX_SLEW_VIOLATION_CORNERS", "MAX_CAP_VIOLATION_CORNERS",
                "SETUP_VIOLATION_CORNERS", "HOLD_VIOLATION_CORNERS"):
        config[key] = ["*"]
    metrics = {key: 0 for key in (
        "design__max_slew_violation__count", "design__max_cap_violation__count",
        "design__max_fanout_violation__count", "timing__setup_vio__count",
        "timing__hold_vio__count", "magic__drc_error__count",
        "klayout__drc_error__count", "design__lvs_error__count",
        "route__antenna_violation__count")}
    metrics.update({"timing__setup__ws": 18.65, "timing__hold__ws": 0.105})
    for corner in corners:
        for base in ("design__max_slew_violation__count", "design__max_cap_violation__count",
                     "design__max_fanout_violation__count", "timing__setup_vio__count", "timing__hold_vio__count"):
            metrics[f"{base}__corner:{corner}"] = 0
        metrics[f"timing__setup__ws__corner:{corner}"] = 18.65
        metrics[f"timing__hold__ws__corner:{corner}"] = 0.105
    return metrics, config


class QualityGateTests(unittest.TestCase):
    def test_accepts_complete_clean_report(self):
        self.assertEqual(validate(*fixture()), [])

    def test_rejects_each_violation_and_missing_counter(self):
        baseline, config = fixture()
        for key in [key for key in baseline if "__count" in key]:
            with self.subTest(key=key, case="violation"):
                metrics = copy.deepcopy(baseline)
                metrics[key] = 1
                self.assertTrue(validate(metrics, config))
            with self.subTest(key=key, case="missing"):
                metrics = copy.deepcopy(baseline)
                del metrics[key]
                self.assertTrue(validate(metrics, config))

    def test_rejects_negative_and_nonfinite_slack(self):
        for key in (key for key in fixture()[0] if "__ws" in key):
            for value in (-0.001, float("nan"), float("inf"), None):
                with self.subTest(key=key, value=value):
                    metrics, config = fixture()
                    metrics[key] = value
                    self.assertTrue(validate(metrics, config))

    def test_rejects_missing_duplicate_and_foreign_corners(self):
        for corners in ([], ["nom_tt_025C_1v80"] * 9, ["foreign"] * 9):
            metrics, config = fixture()
            config["STA_CORNERS"] = corners
            self.assertTrue(validate(metrics, config))

    def test_rejects_disabled_checker_or_relaxed_limit(self):
        for key, value in (("SETUP_VIOLATION_CORNERS", ["*ss*"]),
                           ("MAX_SLEW_VIOLATION_CORNERS", [""]),
                           ("MAX_TRANSITION_CONSTRAINT", 1.5),
                           ("MAX_FANOUT_CONSTRAINT", 20),
                           ("CLOCK_PERIOD", 80)):
            with self.subTest(key=key):
                metrics, config = fixture()
                config[key] = value
                self.assertTrue(validate(metrics, config))


    def test_gl_rejects_leaf_failure_error_and_skip_elements(self):
        for tag in ("failure", "error", "skipped"):
            with self.subTest(tag=tag):
                root = ET.fromstring(
                    '<testsuites><testsuite>'
                    '<testcase name="registers_and_spi_errors"><' + tag +
                    ' message="bad">detail</' + tag + '></testcase>'
                    '<testcase name="uart_tx_8n1"/>'
                    '<testcase name="uart_rx_8n1"/>'
                    '</testsuite></testsuites>')
                errors, report = validate_gl(root)
                self.assertTrue(errors)

    def test_gl_rejects_empty_results(self):
        errors, report = validate_gl(ET.fromstring('<testsuites/>'))
        self.assertTrue(errors)


if __name__ == "__main__":
    unittest.main()
