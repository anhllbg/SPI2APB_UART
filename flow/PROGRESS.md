# UART PPA — 2026-12-05

Status: B2_LOCAL_VERIFIED. Owner: Codex, user's direct-execution authorization. No delegated worker or independent-agent review claimed.
Repository: ttsky-verilog-template. Branch: codex/ppa-20261205. Base commit: 7588d0a0987fff446330a9d84d42952d493a4f80; The local tested PPA snapshot is captured by hashes in the B2 archive.
Allowed implementation files: flow/ and src/config.json. RTL preserved, including original LF/CRLF differences.

Acceptance: reduce cell area and power against frozen B1, retain 25 MHz, nine clean RC/PVT corners, zero DRC/LVS/antenna and current three GL tests PASS.
Implementation: source-locked PowerAreaSizing after ClockSplit; 49 CTS clkbuf_1 and two clkbuf_2. Additional data buf_4 at _0944_/Y repairs post-route slew.
Last verified result: fresh RTL-to-GDS run uart_ppa_B2_20261205; area -6.62%, vectorless nom-TT power -36.74%; all acceptance checks passed. No new timing exception or relaxed limit. SDC is byte-identical to B1.
Verification: quality gate 7 tests PASS; physical checker passes each of nine corners; functional unit-delay GL 3/3 PASS; same-workload VCD power analyzed for B1/B2 with no unannotated pins per OpenSTA's annotation report. No SDF-annotated GL or measured-silicon-power claim.
Review: self-review of source locks, equivalent cell functions, connection preservation, placement legality, unchanged constraints, all corner counters/slacks, PPA units/methods, final netlist provenance and baseline archive hashes.
Evidence: runs/ppa_20261205/COMPARE_B1_B2.md, comparison_B1_B2.json, build_inputs.json and B2_optimized.zip. Existing B0/B1 archives are unchanged.
GitHub publication is authorized by the user. CI must build this source from RTL, check every corner, run GL and precheck, and deploy the resulting viewer. Record the exact pushed commit, run IDs, downloaded metrics and Pages checks in runs/ppa_20261205/github_ci/. Local PASS is not a substitute for those CI results.
