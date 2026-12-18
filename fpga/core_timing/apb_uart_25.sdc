create_clock -name pclk -period 40.000 [get_ports pclk]
derive_clock_uncertainty
# Assumed external synchronous APB budget, ns. Replace with host timing.
set apb_in [get_ports {psel penable pwrite paddr[*] pstrb[*] pwdata[*]}]
set apb_out [get_ports {prdata[*] pready pslverr}]
set_input_delay -clock pclk -max 8.000 $apb_in
set_input_delay -clock pclk -min 0.000 $apb_in
set_output_delay -clock pclk -max 8.000 $apb_out
set_output_delay -clock pclk -min 0.000 $apb_out
# Asynchronous serial/flow inputs. The paths between synchronizer stages are timed.
set_false_path -from [get_ports {rx cts_n}]
# External reset assertion is asynchronous. Reset release is an external obligation.
set_false_path -from [get_ports presetn]
# Asynchronous UART/status outputs have no pclk-synchronous receiver.
set_false_path -to [get_ports {tx rts_n irq}]
