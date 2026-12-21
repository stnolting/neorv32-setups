# Clock: 100 MHz on-board oscillator (GCLK, bank 13)
set_property PACKAGE_PIN Y9 [get_ports clk_i]
set_property IOSTANDARD LVCMOS33 [get_ports clk_i]

# Reset: center push button BTNC (bank 34, VADJ, 1.8 V by default)
set_property PACKAGE_PIN P16 [get_ports rstn_i]
set_property IOSTANDARD LVCMOS18 [get_ports rstn_i]

# GPIO outputs: user LEDs LD0..LD7 (bank 33)
set_property PACKAGE_PIN T22 [get_ports {gpio_o[0]}]
set_property PACKAGE_PIN T21 [get_ports {gpio_o[1]}]
set_property PACKAGE_PIN U22 [get_ports {gpio_o[2]}]
set_property PACKAGE_PIN U21 [get_ports {gpio_o[3]}]
set_property PACKAGE_PIN V22 [get_ports {gpio_o[4]}]
set_property PACKAGE_PIN W22 [get_ports {gpio_o[5]}]
set_property PACKAGE_PIN U19 [get_ports {gpio_o[6]}]
set_property PACKAGE_PIN U14 [get_ports {gpio_o[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {gpio_o[*]}]

# UART0: Pmod JA (bank 13). The on-board USB-UART connects to the PS (MIO 48/49), not to the PL,
# so connect an external 3.3 V USB-UART adapter: JA1 = TX (FPGA output), JA2 = RX (FPGA input).
set_property PACKAGE_PIN Y11 [get_ports uart0_txd_o]
set_property PACKAGE_PIN AA11 [get_ports uart0_rxd_i]
set_property IOSTANDARD LVCMOS33 [get_ports uart0_txd_o]
set_property IOSTANDARD LVCMOS33 [get_ports uart0_rxd_i]
