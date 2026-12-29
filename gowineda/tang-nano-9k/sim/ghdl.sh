#!/usr/bin/env bash
# Simulate the Tang Nano 9K setup with GHDL and print the bootloader UART output.
# Usage: bash sim/ghdl.sh [--stop-time=...]   (default: 30 ms)

set -e

cd "$(dirname "$0")"
GHDL="${GHDL:-ghdl}"
NEORV32=../../../neorv32

mkdir -p build

# Same changes to the top entity as in create_project.tcl: 27 MHz clock, 6 LEDs
sed -E -e 's/100000000;/27000000;/' \
  -e 's/(gpio_o *: out std_ulogic_vector)\([0-9]+ downto 0\)/\1(5 downto 0)/' \
  -e 's/con_gpio_out\([0-9]+ downto 0\);/con_gpio_out(5 downto 0);/' \
  -e 's/(IO_GPIO_NUM *=>) *8,/\1 6,/' \
  $NEORV32/rtl/test_setups/neorv32_test_setup_bootloader.vhd > build/neorv32_test_setup_bootloader.vhd

$GHDL -i --std=08 --workdir=build --work=neorv32 $NEORV32/rtl/core/*.vhd $NEORV32/sim/sim_uart_rx.vhd
$GHDL -i --std=08 --workdir=build --work=work build/neorv32_test_setup_bootloader.vhd tang_nano_9k_tb.vhd
$GHDL -m --std=08 --workdir=build -Pbuild --work=work tang_nano_9k_tb
$GHDL -r --std=08 --workdir=build -Pbuild --work=work tang_nano_9k_tb \
  --max-stack-alloc=0 --ieee-asserts=disable --assert-level=error "${@:---stop-time=30ms}"
