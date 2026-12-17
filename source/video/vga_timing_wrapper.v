
module vga_timing_wrapper (
    input  wire       pixel_clk,
    input  wire       reset,

    output wire       hsync,
    output wire       vsync,

    output wire [3:0] vga_r,
    output wire [3:0] vga_g,
    output wire [3:0] vga_b
);

    wire [9:0] pixel_x;
    wire [9:0] pixel_y;
    wire       video_active;

    vga_timing vga_timing_inst (
        .pixel_clk    (pixel_clk),
        .reset        (reset),
        .pixel_x      (pixel_x),
        .pixel_y      (pixel_y),
        .hsync        (hsync),
        .vsync        (vsync),
        .video_active (video_active)
    );

    vga_pattern vga_pattern_inst (
        .pixel_x      (pixel_x),
        .video_active (video_active),
        .vga_r        (vga_r),
        .vga_g        (vga_g),
        .vga_b        (vga_b)
    );

endmodule
