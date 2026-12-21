-- Smoke test for the ZedBoard setup: run the bootloader top entity with the
-- on-board clock (100 MHz) and the BTNC reset polarity (high = pressed), and
-- print the UART0 output (19200 baud) to the simulator console.

library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity zedboard_tb is
end entity;

architecture zedboard_tb_rtl of zedboard_tb is

  constant f_clock_c : natural := 100000000;
  constant t_clock_c : time := (1 sec) / f_clock_c;

  signal clk  : std_ulogic := '0';
  signal btnc : std_ulogic := '1'; -- button pressed: processor in reset
  signal leds : std_ulogic_vector(7 downto 0);
  signal txd  : std_ulogic;

begin

  clk  <= not clk after (t_clock_c / 2);
  btnc <= '0' after 1 us; -- release the button

  dut: entity work.neorv32_test_setup_bootloader
  generic map (
    CLOCK_FREQUENCY => f_clock_c
  )
  port map (
    clk_i       => clk,
    rstn_i      => btnc,
    gpio_o      => leds,
    uart0_txd_o => txd,
    uart0_rxd_i => '1'
  );

  uart_rx: entity neorv32.sim_uart_rx
  generic map (
    NAME => "zedboard.uart0",
    FCLK => real(f_clock_c),
    BAUD => 19200.0
  )
  port map (
    clk => clk,
    rxd => txd
  );

end architecture;
