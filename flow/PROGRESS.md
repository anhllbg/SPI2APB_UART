# UART ECO integration — 2026-12-04

Status: READY_FOR_CI. Owner: Codex, direct execution authorized by user.
Repository: ttsky-verilog-template, branch main, base 469dec5d193750cc9f0bf2ca4dcedd612992fcc0.
Existing dirty RTL differs only in LF/CRLF; preserve it. Existing flow/eco files are user-promoted tested scripts.
Allowed changes: flow/, src/config.json, .github/workflows/gds.yaml, README.md.
Acceptance: fresh RTL-to-GDS build with 9 corners, zero slew/cap/fanout/setup/hold/DRC/LVS/antenna violations; current 3 GL tests pass on that output.
Tools: LibreLane 3.0.14, image f91b21d75f79871f9ccf37451020b5d2f7b3236881a997ff709c561e8280a30f; tt tools 53ac72e47ea11d042505263ca35e0a7683d12a86; sky130A PDK 8afc8346a57fe1ab7934ba5a6056ea8b43078e71.
Ruling: Continue in the user's selected checkout, preserving all changes; no reset, commit, or push during implementation.
Ruling: Bake the plugin into a pinned derivative image so the standard TinyTapeout action and the local Docker run load the same steps. Do not depend on host-only plugins.
Plan: (1) quality gate regression tests; (2) portable Tcl + registered steps + image; (3) fresh full build; (4) GL tests; (5) workflow/docs and final review.
Last result: user local slew_clock_route_20261204_153151 clean, +18.655982 ns setup / +0.105369 ns hold, GL 3/3 PASS; not yet a fresh integrated build.
Next: run quality tests RED, then implement integration.

Task 1: complete — 7 quality-gate tests pass. Initial placeholder rejected by 50 negative subcases; GL XML leaf failure/error/skipped reproduced 3 failures, fixed with explicit element-presence checks; suite green.
Task 2: complete — portable Tcl and UART.BufferResize/LogicResize/ClockSplit registered in derived image, matching the tested three-stage sequence.
Task 3: complete — fresh full RTL-to-GDS run uart_eco_integrated_20261204_1610, exit 0. All 9 slew corners zero; cap/fanout/setup/hold/Magic DRC/KLayout DRC/LVS/antenna counts zero. Setup +18.655982176034968 ns, hold +0.1053688277565534 ns.
Task 4: complete — actual final powered netlist, Icarus 12.0, cocotb 2.1.0, seed 1796375400, three current external-pin tests PASS, FAIL=0, SKIP=0. UNIT_DELAY functional GL; no SDF annotation.
Task 5: workflow and docs ready. Standard TinyTapeout action retained with local derived image override and pinned tt tools/LibreLane. Physical gate added after action, quality gate regressions added before image build.
Final review: self-review by Codex under user's direct-execution authorization; Orca unavailable. Reviewed portability, source locks, cell/pin preconditions, PG connections, checker filters, final report completeness, GL XML failure handling, preserved dirty RTL. No independent-agent review claimed.
Last verification: Python compile, bash syntax, YAML structure, git diff --check, 7 unit tests, physical+GL report checker all PASS.
Status: READY_FOR_CI. Next: focused commit/push for the user-requested GitHub flow, then inspect the new Actions run.

Ruling: Extend the allowed documentation change to docs/info.md. The existing docs workflow rejects the untouched template placeholder sections; replace them with factual project/pin/test descriptions so the repository's documentation check also passes.
GitHub: implementation commit 138d091dc7182a2758aeb11b3414e3f0b40df77d pushed through the existing github remote. First GDS CI run 47304695685; docs run 47304695676 exposed the pre-existing placeholders; RTL test workflow 47304695595 passed.
