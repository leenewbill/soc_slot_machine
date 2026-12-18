`default_nettype none
`timescale 1ns / 1ps

module rom_async_tb;

    localparam int WIDTH = 4;
    localparam int DEPTH = 1024;
    localparam int ADDRW = $clog2(DEPTH);

    logic [ADDRW-1:0] addr;
    logic [WIDTH-1:0] data;

    logic [WIDTH-1:0] expected [0:DEPTH-1];

    rom_async #(
        .WIDTH(WIDTH),
        .DEPTH(DEPTH),
        .INIT_F("bitmap/lime.mem")
    ) dut (
        .addr(addr),
        .data(data)
    );

    initial begin
        $readmemh("bitmap/lime.mem", expected);

        for (int i = 0; i < DEPTH; i++) begin
            addr = ADDRW'(i);
            #1;

            if (data !== expected[i]) begin
                $error("Mismatch at address %0d: expected %h, got %h",
                       i, expected[i], data);
                $fatal;
            end
        end

        $display("PASS: all %0d ROM addresses verified.", DEPTH);
        $finish;
    end

endmodule

`default_nettype wire
