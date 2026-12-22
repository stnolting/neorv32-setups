# Clock: 200 MHz differential on-board oscillator
set_property -dict { PACKAGE_PIN AD12 IOSTANDARD LVDS } [get_ports sysclk_p_i]
set_property -dict { PACKAGE_PIN AD11 IOSTANDARD LVDS } [get_ports sysclk_n_i]

# Reset: CPU RESET push button (low-active)
set_property -dict { PACKAGE_PIN R19 IOSTANDARD LVCMOS33 } [get_ports rstn_i]

# GPIO outputs: user LEDs LD0..LD7
set_property -dict { PACKAGE_PIN T28 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[0]}]
set_property -dict { PACKAGE_PIN V19 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[1]}]
set_property -dict { PACKAGE_PIN U30 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[2]}]
set_property -dict { PACKAGE_PIN U29 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[3]}]
set_property -dict { PACKAGE_PIN V20 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[4]}]
set_property -dict { PACKAGE_PIN V26 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[5]}]
set_property -dict { PACKAGE_PIN W24 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[6]}]
set_property -dict { PACKAGE_PIN W23 IOSTANDARD LVCMOS33 } [get_ports {gpio_o[7]}]

# UART0: on-board USB-UART bridge (connector "UART")
set_property -dict { PACKAGE_PIN Y23 IOSTANDARD LVCMOS33 } [get_ports uart0_txd_o]
set_property -dict { PACKAGE_PIN Y20 IOSTANDARD LVCMOS33 } [get_ports uart0_rxd_i]

# Configuration bank voltage
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
