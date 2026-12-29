-- Smoke test for the Tang Nano 20K setup: run the bootloader top entity with the
-- on-board clock (27 MHz) and the polarity of the RESET button (high = pressed),
-- and print the UART0 output (19200 baud) to the simulator console.

library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity tang_nano_20k_tb is
end entity;

architecture tang_nano_20k_tb_rtl of tang_nano_20k_tb is

  constant f_clock_c : natural := 27000000;
  constant t_clock_c : time := (1 sec) / f_clock_c;

  signal clk  : std_ulogic := '0';
  signal rst  : std_ulogic := '1'; -- button pressed: processor in reset
  signal leds : std_ulogic_vector(5 downto 0);
  signal txd  : std_ulogic;

begin

  clk  <= not clk after (t_clock_c / 2);
  rst  <= '0' after 1 us; -- release the button

  -- no generic map: ghdl.sh, like create_project.tcl, sets the clock frequency
  dut: entity work.neorv32_test_setup_bootloader
  port map (
    clk_i       => clk,
    rst_i       => rst,
    gpio_o      => leds,
    uart0_txd_o => txd,
    uart0_rxd_i => '1'
  );

  uart_rx: entity neorv32.sim_uart_rx
  generic map (
    NAME => "tang_nano_20k.uart0",
    FCLK => real(f_clock_c),
    BAUD => 19200.0
  )
  port map (
    clk => clk,
    rxd => txd
  );

end architecture;
