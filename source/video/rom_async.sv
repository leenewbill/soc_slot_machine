`default_nettype none
`timescale 1ns / 1ps

module rom_async #(
    parameter int WIDTH = 8,
    parameter int DEPTH = 256,
    parameter INIT_F = "",
    localparam int ADDRW = (DEPTH > 1) ? $clog2(DEPTH) : 1
) (
    input  logic [ADDRW-1:0] addr,
    output logic [WIDTH-1:0] data
);

    logic [WIDTH-1:0] memory [0:DEPTH-1];

    initial begin
        if (INIT_F != "") begin
            $display("rom_async: loading '%s'", INIT_F);
            $readmemh(INIT_F, memory);
        end
    end

    always_comb begin
        data = memory[addr];
    end

endmodule

`default_nettype wire
