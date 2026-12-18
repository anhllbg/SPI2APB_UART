# CLOCK_50 cấp 50 MHz cho ALTPLL. TimeQuest suy ra clk_25 và độ bất định.
create_clock -name CLOCK_50 -period 20.000 [get_ports {CLOCK_50}]
derive_pll_clocks
derive_clock_uncertainty

# KEY0_N chỉ tác động bất đồng bộ vào chuỗi nhả reset.
set_false_path -from [get_ports {KEY0_N}]
# SPI, RX không cùng pha clk_25. RTL lấy mẫu qua hai FF trước khi xử lý.
set_false_path -from [get_ports {SPI_SCLK SPI_CS_N SPI_MOSI UART_RX}]
# Các LED chỉ để quan sát. Giới hạn trễ trong FPGA ra MISO/TX ở 20 ns.
set_false_path -to [get_ports {LEDG[*]}]
set_max_delay 20.000 -to [get_ports {SPI_MISO UART_TX}]
set_min_delay 0.000 -to [get_ports {SPI_MISO UART_TX}]

# Giới hạn trễ ra LCD ở 20 ns. DATA và RS ổn định 1 us trước cạnh lên EN.
set_max_delay 20.000 -to [get_ports {LCD_DATA[*] LCD_EN LCD_RS}]
set_min_delay 0.000 -to [get_ports {LCD_DATA[*] LCD_EN LCD_RS}]
