# Chạy trong Questa từ thư mục sim. Có thể chỉ định QUARTUS_ROOTDIR trước khi chạy.
if {![file isfile tb_de2_spi_uart.v]} { error "Hay cd vao thu muc fpga/sim truoc" }
set q ""
if {[info exists env(QUARTUS_ROOTDIR)]} { set q $env(QUARTUS_ROOTDIR) }
if {![file isfile "$q/eda/sim_lib/cycloneive_atoms.v"]} { error "Kiem tra QUARTUS_ROOTDIR va thu vien Cyclone IV E" }

# Biên dịch thư viện PLL, RTL gốc, top DE2-115 và testbench trong thư viện riêng.
if {![file exists de2_work]} { vlib de2_work }
vlog -quiet -work de2_work "$q/eda/sim_lib/altera_mf.v" "$q/eda/sim_lib/cycloneive_atoms.v"
set fp [open ../DE2_SPI_UART.qsf r]
set sources {}
while {[gets $fp line] >= 0} {
    if {[regexp {^set_global_assignment -name VERILOG_FILE (\S+)} $line -> src]} {
        lappend sources ../$src
    }
}
close $fp
eval vlog -quiet -work de2_work $sources tb_de2_spi_uart.v
vsim -t 1ps -voptargs=+acc de2_work.tb_de2_spi_uart
onfinish stop
run -all
if {[examine -radix decimal /tb_de2_spi_uart/errors] != 0} { error "FAIL tb_de2_spi_uart" }
