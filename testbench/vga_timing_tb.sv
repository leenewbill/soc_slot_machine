
module vga_timing_tb;

    logic pixel_clk = 1'b0;
    logic reset = 1'b1;

    logic [9:0] pixel_x;
    logic [9:0] pixel_y;
    logic       hsync;
    logic       vsync;
    logic       video_active;

    integer expected_x = 0;
    integer expected_y = 0;

    localparam integer H_TOTAL = 800;
    localparam integer V_TOTAL = 525;

    vga_timing dut (
        .pixel_clk   (pixel_clk),
        .reset       (reset),
        .pixel_x     (pixel_x),
        .pixel_y     (pixel_y),
        .hsync       (hsync),
        .vsync       (vsync),
        .video_active(video_active)
    );

    // 100 MHz test clock
    always #5 pixel_clk <= ~pixel_clk;

    // Check all outputs for an expected pixel position.
    task automatic check_state(
        input integer exp_x,
        input integer exp_y
    );
        logic expected_hsync;
        logic expected_vsync;
        logic expected_active;

        begin
            expected_hsync = !(
                (exp_x >= 656) && (exp_x < 752)
            );

            expected_vsync = !(
                (exp_y >= 490) && (exp_y < 492)
            );

            expected_active = (
                (exp_x < 640) && (exp_y < 480)
            );

            if (pixel_x !== exp_x[9:0])
                $fatal(1, "pixel_x mismatch: expected %0d, got %0d",
                       exp_x, pixel_x);

            if (pixel_y !== exp_y[9:0])
                $fatal(1, "pixel_y mismatch: expected %0d, got %0d",
                       exp_y, pixel_y);

            if (hsync !== expected_hsync)
                $fatal(1, "hsync mismatch at (%0d, %0d)",
                       exp_x, exp_y);

            if (vsync !== expected_vsync)
                $fatal(1, "vsync mismatch at (%0d, %0d)",
                       exp_x, exp_y);

            if (video_active !== expected_active)
                $fatal(1, "video_active mismatch at (%0d, %0d)",
                       exp_x, exp_y);
        end
    endtask

    initial begin
        $display("Starting VGA timing testbench");

        // Apply reset for two clock cycles.
        repeat (2) @(posedge pixel_clk);
        @(negedge pixel_clk);
        reset = 1'b0;

        // Verify the initial counter position.
        #1;
        check_state(0, 0);

        // Check every pixel position in one complete frame.
        for (integer cycle = 0;
             cycle < H_TOTAL * V_TOTAL;
             cycle = cycle + 1) begin

            @(posedge pixel_clk);
            #1;

            if (expected_x == H_TOTAL - 1) begin
                expected_x = 0;

                if (expected_y == V_TOTAL - 1)
                    expected_y = 0;
                else
                    expected_y = expected_y + 1;
            end
            else begin
                expected_x = expected_x + 1;
            end

            check_state(expected_x, expected_y);
        end

        $display("PASS: Complete 800 x 525 frame verified");

        // Verify that reset returns both counters to zero.
        @(negedge pixel_clk);
        reset = 1'b1;

        @(posedge pixel_clk);
        #1;
        check_state(0, 0);

        $display("PASS: Reset behavior verified");
        $display("All VGA timing tests passed.");

        $finish;
    end

endmodule
