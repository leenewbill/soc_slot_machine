# MiniZed VGA Bring-Up

## Hardware

- Board: Avnet MiniZed
- FPGA: XC7Z007S
- Video adapter: Digilent Pmod VGA (410-345, Rev C)
- Display mode: 640x480 at 60 Hz
- Pixel clock: 25.2 MHz

See [vga_pmod_pinout.md](vga_pmod_pinout.md) for wiring and FPGA pin assignments.

## FPGA Programming

1. Connect the MiniZed JTAG/UART USB port to the PC.
2. Connect the AUX PWR USB port to a suitable 5 V power source.
3. Open `vivado/soc_slot_machine.xpr` in Vivado.
4. Open Hardware Manager and connect to the MiniZed.
5. Program the FPGA using:

   `vivado/soc_slot_machine.runs/impl_1/design_1_wrapper.bit`

## Zynq Processing System Initialization

PS initialization is required after a cold power-up to activate VGA output.

Launch XSCT from the VS Code WSL terminal:

```bash
/mnt/c/AMDDesignTools/2025.2/Vitis/bin/xsct.bat
```

At the XSCT prompt, execute:

```tcl
connect
targets -set -filter {name =~ "ARM Cortex-A9 MPCore #0"}
source {C:/Lee/Engineering/Projects/SoC Slot Machine/repos/soc_slot_machine/vivado/soc_slot_machine.gen/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl}
ps7_init
ps7_post_config
```

VGA color bars should appear after `ps7_post_config` completes.

## Clocking Architecture

- MiniZed 33.333 MHz oscillator supplies PS_CLK.
- Processing System generates FCLK_CLK0 at 100 MHz.
- Clocking Wizard generates the 25.2 MHz pixel clock.
- Processor System Reset synchronizes reset release.
- VGA timing logic generates 640x480 at 60 Hz.