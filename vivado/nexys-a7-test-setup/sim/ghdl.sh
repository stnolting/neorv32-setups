#!/usr/bin/env bash
# Simulate the Nexys A7 setup with GHDL and print the bootloader UART output.
# Usage: bash sim/ghdl.sh [--stop-time=...]   (default: 30 ms)

set -e

cd "$(dirname "$0")"
GHDL="${GHDL:-ghdl}"
NEORV32=../../../neorv32

mkdir -p build

$GHDL -i --std=08 --workdir=build --work=neorv32 $NEORV32/rtl/core/*.vhd $NEORV32/sim/sim_uart_rx.vhd
$GHDL -i --std=08 --workdir=build --work=work $NEORV32/rtl/test_setups/neorv32_test_setup_bootloader.vhd nexys_a7_tb.vhd
$GHDL -m --std=08 --workdir=build -Pbuild --work=work nexys_a7_tb
$GHDL -r --std=08 --workdir=build -Pbuild --work=work nexys_a7_tb \
  --max-stack-alloc=0 --ieee-asserts=disable --assert-level=error "${@:---stop-time=30ms}"
