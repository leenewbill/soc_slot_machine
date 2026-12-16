# SoC Slot Machine

An FPGA-based slot machine project targeting the Avnet MiniZed development
board. This project builds on the earlier VGA Slot Machine design and explores
porting it to a Zynq-7000 SoC platform.

## Hardware Platform

- **Development board:** Avnet MiniZed
- **FPGA:** Xilinx Zynq-7000, `xc7z007sclg225-1`
- **Video output:** Digilent VGA Pmod adapter
- **Development tools:** AMD Vivado

## Project Goals

1. Port the existing VGA Slot Machine design to the MiniZed programmable logic.
2. Adapt the video output and hardware interfaces to the new platform.
3. Establish a working FPGA implementation using the MiniZed and VGA Pmod.
4. Explore integration of the Zynq processing system, ARM processor, and AXI
   interfaces as a subsequent development stage.

## Development Approach

Development will proceed incrementally:

1. Establish the Vivado project and board-level constraints.
2. Implement and verify a basic VGA test pattern.
3. Port the slot machine design into the new platform.
4. Verify the integrated design on hardware.
5. Investigate optional processing-system and AXI integration.

## Repository Organization

| Directory | Contents |
|---|---|
| `vivado/` | Vivado project configuration |
| `source/common/` | Shared logic and utility modules |
| `source/game/` | Slot machine game logic |
| `source/video/` | VGA timing and video generation |
| `source/platform/` | Platform-specific interfaces and logic |
| `constraint/` | FPGA pin assignments and timing constraints |
| `bitmap/` | Image and bitmap assets |
| `testbench/` | Simulation testbenches |
| `docs/` | Architecture notes and project documentation |

## Project Status

**Initial project setup.** The Vivado project has been created for the MiniZed
and relocated into this repository. Design implementation and hardware
verification have not yet begun.
