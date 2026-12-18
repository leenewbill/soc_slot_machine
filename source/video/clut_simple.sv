`default_nettype none
`timescale 1ns / 1ps

module clut_simple #(
    parameter int COLRW = 12,
    parameter int CIDXW = 4,
    parameter F_PAL = "bitmap/slot_machine_4b.mem"
) (
    input  logic [CIDXW-1:0] cidx,
    output logic [COLRW-1:0] colr
);

    rom_async #(
        .WIDTH(COLRW),
        .DEPTH(2**CIDXW),
        .INIT_F(F_PAL)
    ) rom_palette (
        .addr(cidx),
        .data(colr)
    );

endmodule

`default_nettype wire
