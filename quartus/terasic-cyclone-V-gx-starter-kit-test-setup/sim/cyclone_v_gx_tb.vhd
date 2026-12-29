-- Smoke test for the Cyclone V GX Starter Kit setup: run the bootloader top entity with the
-- on-board clock (50 MHz) and the polarity of the KEY0 button (low = pressed),
-- and print the UART0 output (19200 baud) to the simulator console.

library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity cyclone_v_gx_tb is
end entity;

architecture cyclone_v_gx_tb_rtl of cyclone_v_gx_tb is

  constant f_clock_c : natural := 50000000;
  constant t_clock_c : time := (1 sec) / f_clock_c;

  signal clk  : std_ulogic := '0';
  signal rstn : std_ulogic := '0'; -- button pressed: processor in reset
  signal leds : std_ulogic_vector(7 downto 0);
  signal txd  : std_ulogic;

begin

  clk  <= not clk after (t_clock_c / 2);
  rstn <= '1' after 1 us; -- release the button

  -- no generic map: ghdl.sh, like create_project.tcl, sets the clock frequency
  dut: entity work.neorv32_test_setup_bootloader
  port map (
    clk_i       => clk,
    rstn_i      => rstn,
    gpio_o      => leds,
    uart0_txd_o => txd,
    uart0_rxd_i => '1'
  );

  uart_rx: entity neorv32.sim_uart_rx
  generic map (
    NAME => "cyclone_v_gx.uart0",
    FCLK => real(f_clock_c),
    BAUD => 19200.0
  )
  port map (
    clk => clk,
    rxd => txd
  );

end architecture;
