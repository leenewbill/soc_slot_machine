
module vga_pattern (
    input  logic [9:0] pixel_x,
    input  logic       video_active,

    output logic [3:0] vga_r,
    output logic [3:0] vga_g,
    output logic [3:0] vga_b
);

    always_comb begin
        // Default to black.
        vga_r = 4'h0;
        vga_g = 4'h0;
        vga_b = 4'h0;

        if (video_active) begin
            if (pixel_x < 80) begin
                // White
                vga_r = 4'hF;
                vga_g = 4'hF;
                vga_b = 4'hF;
            end
            else if (pixel_x < 160) begin
                // Yellow
                vga_r = 4'hF;
                vga_g = 4'hF;
                vga_b = 4'h0;
            end
            else if (pixel_x < 240) begin
                // Cyan
                vga_r = 4'h0;
                vga_g = 4'hF;
                vga_b = 4'hF;
            end
            else if (pixel_x < 320) begin
                // Green
                vga_r = 4'h0;
                vga_g = 4'hF;
                vga_b = 4'h0;
            end
            else if (pixel_x < 400) begin
                // Magenta
                vga_r = 4'hF;
                vga_g = 4'h0;
                vga_b = 4'hF;
            end
            else if (pixel_x < 480) begin
                // Red
                vga_r = 4'hF;
                vga_g = 4'h0;
                vga_b = 4'h0;
            end
            else if (pixel_x < 560) begin
                // Blue
                vga_r = 4'h0;
                vga_g = 4'h0;
                vga_b = 4'hF;
            end
            // Remaining 80 pixels: black.
        end
    end

endmodule
