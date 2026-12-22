# 200 MHz input clock; the 100 MHz processor clock is derived from the MMCM automatically
create_clock -name sysclk -period 5.000 [get_ports sysclk_p_i]

# Asynchronous / slow I/O
set_false_path -from [get_ports {rstn_i uart0_rxd_i}]
set_false_path -to   [get_ports {gpio_o[*] uart0_txd_o}]
