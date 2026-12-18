set out $::env(E8_OUT)
file mkdir $out
read_liberty $::env(E8_LIB)
read_verilog $::env(E8_NETLIST)
link_design $::env(E8_TOP)
read_sdc $::env(E8_SDC)
read_spef $::env(E8_SPEF)
report_units
check_setup -verbose > $out/check_setup.rpt
report_parasitic_annotation -report_unannotated > $out/parasitic_annotation.rpt
report_checks -path_delay max -group_path_count 3 -fields {slew cap input_pins fanout} -digits 8 > $out/setup.rpt
report_checks -path_delay min -group_path_count 3 -fields {slew cap input_pins fanout} -digits 8 > $out/hold.rpt
report_check_types -max_slew -max_capacitance -max_fanout -violators -digits 8 > $out/checks.rpt
set line [format "setup_ws=%.8f hold_ws=%.8f setup_tns=%.8f hold_tns=%.8f" [worst_slack -max] [worst_slack -min] [total_negative_slack -max] [total_negative_slack -min]]
set f [open "$out/summary.txt" w]
puts $f $line
close $f
puts $line
exit
