-- ================================================================================ --
-- NEORV32 - Board Top For The Digilent Genesys 2                                   --
-- -------------------------------------------------------------------------------- --
-- Converts the 200 MHz differential on-board clock to 100 MHz and instantiates     --
-- the default bootloader test setup.                                               --
-- -------------------------------------------------------------------------------- --
-- The NEORV32 RISC-V Processor - https://github.com/stnolting/neorv32              --
-- Copyright (c) NEORV32 contributors.                                              --
-- Licensed under the BSD-3-Clause license, see LICENSE for details.                --
-- SPDX-License-Identifier: BSD-3-Clause                                            --
-- ================================================================================ --

library ieee;
use ieee.std_logic_1164.all;

library unisim;
use unisim.vcomponents.all;

entity genesys2_test_setup_top is
  port (
    -- Global control --
    sysclk_p_i  : in  std_ulogic; -- 200 MHz differential clock
    sysclk_n_i  : in  std_ulogic;
    rstn_i      : in  std_ulogic; -- CPU RESET button, low-active
    -- GPIO --
    gpio_o      : out std_ulogic_vector(7 downto 0); -- LEDs LD0..LD7
    -- UART0 --
    uart0_txd_o : out std_ulogic; -- UART0 send data
    uart0_rxd_i : in  std_ulogic  -- UART0 receive data
  );
end entity;

architecture genesys2_test_setup_top_rtl of genesys2_test_setup_top is

  signal clk_200, clk_100_raw, clk_100, clk_fb, locked, rst : std_ulogic;

begin

  -- Clock Generator: 200 MHz -> VCO 1000 MHz -> 100 MHz -------------------------------------
  -- -------------------------------------------------------------------------------------------
  clk_ibuf_inst: IBUFDS
  port map (
    I  => sysclk_p_i,
    IB => sysclk_n_i,
    O  => clk_200
  );

  mmcm_inst: MMCME2_BASE
  generic map (
    CLKIN1_PERIOD    => 5.0,
    DIVCLK_DIVIDE    => 1,
    CLKFBOUT_MULT_F  => 5.0,
    CLKOUT0_DIVIDE_F => 10.0
  )
  port map (
    CLKIN1    => clk_200,
    CLKFBIN   => clk_fb,
    CLKFBOUT  => clk_fb,
    CLKFBOUTB => open,
    CLKOUT0   => clk_100_raw,
    CLKOUT0B  => open,
    CLKOUT1   => open,
    CLKOUT1B  => open,
    CLKOUT2   => open,
    CLKOUT2B  => open,
    CLKOUT3   => open,
    CLKOUT3B  => open,
    CLKOUT4   => open,
    CLKOUT5   => open,
    CLKOUT6   => open,
    LOCKED    => locked,
    PWRDWN    => '0',
    RST       => rst
  );

  clk_bufg_inst: BUFG
  port map (
    I => clk_100_raw,
    O => clk_100
  );

  -- the reset button resets the clock generator; the processor stays in reset until the clock is stable --
  rst <= not rstn_i;

  -- Default Bootloader Test Setup --------------------------------------------------------------
  -- -------------------------------------------------------------------------------------------
  neorv32_test_setup_inst: entity work.neorv32_test_setup_bootloader
  generic map (
    CLOCK_FREQUENCY => 100000000
  )
  port map (
    clk_i       => clk_100,
    rstn_i      => locked,
    gpio_o      => gpio_o,
    uart0_txd_o => uart0_txd_o,
    uart0_rxd_i => uart0_rxd_i
  );

end architecture;
