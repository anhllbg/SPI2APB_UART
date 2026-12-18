# Tổng hợp riêng hai top với cùng thư viện SKY130 HD tại TT.
set name $::env(TOP)
set path $::env(OUT)/$name
set lib $::env(LIB)
set flags [list -liberty $lib]
set input [open $::env(OUT)/excluded.txt]
while {[gets $input cell] >= 0} {
    if {$cell ne ""} {lappend flags -dont_use $cell}
}
close $input
yosys read_liberty -lib $lib
yosys read_verilog -sv {*}[lsort [glob $::env(RTL_DIR)/*.v]]
yosys hierarchy -check -top $name
yosys synth -flatten -top $name
foreach pass {dfflibmap abc} {yosys $pass {*}$flags}
yosys setundef -zero
yosys opt_clean
set tie sky130_fd_sc_hd__conb_1
yosys hilomap -singleton -hicell $tie HI -locell $tie LO
yosys tee -o $path.stat.txt stat -liberty $lib
yosys check -assert
yosys write_verilog -noexpr -noattr $path.v
