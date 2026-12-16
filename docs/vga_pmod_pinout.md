# VGA Pmod Interface

## Hardware

- **FPGA board:** Avnet MiniZed
- **FPGA:** Zynq-7000 `xc7z007sclg225-1`
- **Video adapter:** Digilent Pmod VGA (410-345)
- **Video format:** 12-bit RGB (RGB444)
- **Digital I/O standard:** LVCMOS33

## Physical Connection

The VGA Pmod is connected to both MiniZed Pmod headers:

- VGA Pmod J1 connects to MiniZed PMOD1 (connector closest to the
  board's top edge).
- VGA Pmod J2 connects to MiniZed PMOD2 (the other connector).

## Signal Mapping

### VGA Pmod J1 — Red and Blue

| VGA Signal | VGA Pmod Pin | MiniZed Header | FPGA Package Pin |
|---|---:|---|---|
| R0 | 1 | PMOD1-1 | L15 |
| R1 | 2 | PMOD1-2 | M15 |
| R2 | 3 | PMOD1-3 | L14 |
| R3 | 4 | PMOD1-4 | M14 |
| B0 | 7 | PMOD1-7 | K13 |
| B1 | 8 | PMOD1-8 | L13 |
| B2 | 9 | PMOD1-9 | N13 |
| B3 | 10 | PMOD1-10 | N14 |

### VGA Pmod J2 — Green and Synchronization

| VGA Signal | VGA Pmod Pin | MiniZed Header | FPGA Package Pin |
|---|---:|---|---|
| G0 | 1 | PMOD2-1 | P13 |
| G1 | 2 | PMOD2-2 | P14 |
| G2 | 3 | PMOD2-3 | N11 |
| G3 | 4 | PMOD2-4 | N12 |
| HS | 7 | PMOD2-7 | P15 |
| VS | 8 | PMOD2-8 | R15 |

## Electrical Interface

- RGB signals: 4 bits per color, 12 bits total.
- Synchronization: horizontal sync (HS) and vertical sync (VS).
- FPGA I/O standard: LVCMOS33.
- VGA Pmod supply: 3.3 V.

## References

- Digilent Pmod VGA Reference Manual:
  https://digilent.com/reference/pmod/pmodvga/start
- Avnet MiniZed HDL and pin constraints:
  https://github.com/Avnet/hdl/blob/master/Boards/MINIZED/minized_pins.xdc

## Verification Status

- Physical connection orientation was confirmed by inspection of the
  connected hardware and user confirmation.
- MiniZed header-to-FPGA package pin assignments were cross-checked against
  Avnet's `minized_pins.xdc`.
- `LVCMOS33` assignments were confirmed in Avnet's reference constraints.
- VGA signal assignments follow the Digilent Pmod VGA connector pinout.
- Pmod VGA J1 and J2 signal assignments were verified against the
  Digilent Pmod VGA Rev. C Reference Manual (410-345).

The final project XDC has not yet been created. Signal operation has not
yet been verified on hardware.
