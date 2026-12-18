# Giữ clock lý tưởng trước khi trích ký sinh dây.
set out $::env(OUT)
read_liberty $::env(LIB)
read_verilog $::env(NETLIST)
link_design $::env(TOP)
read_sdc $::env(SDC)
check_setup -verbose > $out/check_setup.rpt
foreach {mode label} {max setup min hold} {
    report_checks -path_delay $mode -fields {slew cap input_pins fanout} -group_path_count 10 -digits 4 > $out/$label.rpt
}
report_check_types -max_slew -max_capacitance -max_fanout -violators -digits 4 > $out/checks.rpt
set f [open $out/summary.txt w]
puts $f [format "CORNER=%s setup_ws=%.4f setup_tns=%.4f hold_ws=%.4f hold_tns=%.4f max_slew=%d max_cap=%d max_fanout=%d" \
    $::env(CORNER) [worst_slack -max] [total_negative_slack -max] [worst_slack -min] [total_negative_slack -min] \
    [sta::max_slew_violation_count] [sta::max_capacitance_violation_count] [sta::max_fanout_violation_count]]
close $f
exit
