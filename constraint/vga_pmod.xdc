# =============================================================================
# SoC Slot Machine — MiniZed VGA Pmod Constraints
#
# Target: Avnet MiniZed
# FPGA:   xc7z007sclg225-1
# Adapter: Digilent Pmod VGA (410-345)
#
# VGA Pmod J1 -> MiniZed PMOD1
# VGA Pmod J2 -> MiniZed PMOD2
# I/O standard: LVCMOS33
# =============================================================================

# Red — VGA Pmod J1
set_property PACKAGE_PIN L15 [get_ports {vga_r[0]}]
set_property PACKAGE_PIN M15 [get_ports {vga_r[1]}]
set_property PACKAGE_PIN L14 [get_ports {vga_r[2]}]
set_property PACKAGE_PIN M14 [get_ports {vga_r[3]}]

# Blue — VGA Pmod J1
set_property PACKAGE_PIN K13 [get_ports {vga_b[0]}]
set_property PACKAGE_PIN L13 [get_ports {vga_b[1]}]
set_property PACKAGE_PIN N13 [get_ports {vga_b[2]}]
set_property PACKAGE_PIN N14 [get_ports {vga_b[3]}]

# Green — VGA Pmod J2
set_property PACKAGE_PIN P13 [get_ports {vga_g[0]}]
set_property PACKAGE_PIN P14 [get_ports {vga_g[1]}]
set_property PACKAGE_PIN N11 [get_ports {vga_g[2]}]
set_property PACKAGE_PIN N12 [get_ports {vga_g[3]}]

# Synchronization — VGA Pmod J2
set_property PACKAGE_PIN P15 [get_ports vga_hs]
set_property PACKAGE_PIN R15 [get_ports vga_vs]

# I/O standard
set_property IOSTANDARD LVCMOS33 [get_ports {
    vga_r[*] vga_g[*] vga_b[*] vga_hs vga_vs
}]
