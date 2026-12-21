# NEORV32 Test Setup for the Digilent ZedBoard

This setup provides a simple script-based "demo setup" for the NEORV32 processor on the ZedBoard.
It uses the simplified
[`neorv32_test_setup_bootloader.vhd`](https://github.com/stnolting/neorv32/blob/main/rtl/test_setups/neorv32_test_setup_bootloader.vhd)
top entity (clock, reset, UART and 8 GPIO outputs), with an inverted reset for the active-high push button.

* FPGA Board: :books: [Digilent ZedBoard](https://digilent.com/reference/programmable-logic/zedboard/start)
* FPGA: AMD Zynq-7000 `xc7z020clg484-1`
* Toolchain: AMD Vivado (tested with Vivado 2025.2)

### FPGA Utilization

```
Total LUT's      2122 / 53,200 ( 3.99 % )
Total registers  1435 / 106,400 ( 1.35 % )
Total Block RAM     8 / 140 ( 5.71 % )
```

Timing at 100 MHz: WNS +1.284 ns, WHS +0.105 ns.

## NEORV32 Configuration

* CPU: `rv32imc_Zicsr_Zicntr`
* Memory: 16kB IMEM, 8kB DMEM, bootloader ROM
* Peripherals: `GPIO`, `CLINT`, `UART0`
* Tested with NEORV32 version `1.13.5`
* Clock: 100 MHz from the on-board oscillator (`GCLK`, pin Y9)
* Reset: center push button `BTNC` (pin P16); press it to reset the processor
* GPIO output port `gpio_o` bits 0..7 connect to the user LEDs LD0..LD7
* UART0 connects to Pmod header JA: `uart0_txd_o` on JA1 (Y11), `uart0_rxd_i` on JA2 (AA11)

:warning: The on-board USB-UART bridge of the ZedBoard connects to the processing system (MIO 48/49),
not to the programmable logic. Connect an external 3.3 V USB-UART adapter to JA1/JA2 and GND
to talk to the bootloader (19200 baud, 8N1).

:warning: `BTNC` is in bank 34, which is powered by VADJ. The constraints assume the default
VADJ setting of 1.8 V (jumper J18). Change the `IOSTANDARD` of `rstn_i` if you use another setting.

## How To Run

From this folder, run `vivado -mode batch -nojournal -nolog -source create_project.tcl`.
The script creates the project in `work` and runs the implementation up to
`work/zedboard-test-setup.runs/impl_1/neorv32_test_setup_bootloader.bit`.

The bootloader uses `gpio_o(0)` as its status LED, so LD0 blinks while the bootloader waits.
This is a quick check that the bitstream runs, before you connect a UART adapter.

## Simulation

`sim/ghdl.sh` simulates the top entity with GHDL, using the board clock and reset polarity,
and prints the bootloader output of UART0 to the console:

```
bash sim/ghdl.sh
```
