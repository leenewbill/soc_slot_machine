`default_nettype none
`timescale 1ns / 1ps

module clut_simple_tb;

    logic [3:0] cidx;
    logic [11:0] colr;

    logic [11:0] expected [0:15];

    clut_simple dut (
        .cidx(cidx),
        .colr(colr)
    );

    initial begin
        expected[0]  = 12'h000;
        expected[1]  = 12'h0F0;
        expected[2]  = 12'hF70;
        expected[3]  = 12'h528;
        expected[4]  = 12'hFF0;
        expected[5]  = 12'h00F;
        expected[6]  = 12'hD02;
        expected[7]  = 12'h333;
        expected[8]  = 12'hFFF;
        expected[9]  = 12'hF0F;
        expected[10] = 12'h533;
        expected[11] = 12'h070;
        expected[12] = 12'h000;
        expected[13] = 12'h000;
        expected[14] = 12'h000;
        expected[15] = 12'h000;

        for (int i = 0; i < 16; i++) begin
            cidx = 4'(i);
            #1;

            if (colr !== expected[i]) begin
                $error("Mismatch at index %h: expected %03h, got %03h",
                       i, expected[i], colr);
                $fatal;
            end
        end

        $display("PASS: all 16 CLUT entries verified.");
        $finish;
    end

endmodule

`default_nettype wire
