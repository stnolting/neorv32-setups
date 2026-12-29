#!/usr/bin/env bash
# Simulate the Cyclone V GX Starter Kit setup with GHDL and print the bootloader UART output.
# Usage: bash sim/ghdl.sh [--stop-time=...]   (default: 30 ms)

set -e

cd "$(dirname "$0")"
GHDL="${GHDL:-ghdl}"
NEORV32=../../../neorv32

mkdir -p build

# Same change to the top entity as in create_project.tcl: 50 MHz clock
sed 's/100000000/50000000/g' $NEORV32/rtl/test_setups/neorv32_test_setup_bootloader.vhd > build/neorv32_test_setup_bootloader.vhd

$GHDL -i --std=08 --workdir=build --work=neorv32 $NEORV32/rtl/core/*.vhd $NEORV32/sim/sim_uart_rx.vhd
$GHDL -i --std=08 --workdir=build --work=work build/neorv32_test_setup_bootloader.vhd cyclone_v_gx_tb.vhd
$GHDL -m --std=08 --workdir=build -Pbuild --work=work cyclone_v_gx_tb
$GHDL -r --std=08 --workdir=build -Pbuild --work=work cyclone_v_gx_tb \
  --max-stack-alloc=0 --ieee-asserts=disable --assert-level=error "${@:---stop-time=30ms}"
