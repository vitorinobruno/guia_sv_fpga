module genius (
	input logic CLOCK_50,
	input logic [3:0] KEY,
	input logic SW,
	input logic SW2,
	output logic [17:0] LEDR,
	output logic [3:0] LEDG,
	output logic [7:0] VGA_R,
	output logic [7:0] VGA_G,
	output logic [7:0] VGA_B,
	output logic VGA_HS,
	output logic VGA_VS,
	output logic VGA_BLANK,
	output logic VGA_CLK
);

	localparam int DELAY_CYCLES = 250_000_000; //Delay de 5 seg
	logic [28:0] delay_cnt;
	logic delay_done;

	always_ff @(posedge CLOCK_50 or negedge SW2) begin
		if (!SW2) begin
			delay_cnt  <= 0;
			delay_done <= 0;
		end else if (!delay_done) begin
			if (delay_cnt == DELAY_CYCLES-1) begin
				delay_done <= 1;
			end else begin
				delay_cnt <= delay_cnt + 1;
			end
		end
	end

	logic game_reset_n;
	assign game_reset_n = SW2 & delay_done;

	genius_fpga Genius (
		.CLOCK_50(CLOCK_50),
		.KEY(KEY),
		.SW(SW),
		.SW2(game_reset_n),
		.LEDR(LEDR),
		.LEDG(LEDG)
	);

	vga_genius u_vga (
		.clk(CLOCK_50),
		.reset_n(SW2),
		.LEDG(LEDG),
		.red(VGA_R),
		.green(VGA_G),
		.blue(VGA_B),
		.hsync(VGA_HS),
		.vsync(VGA_VS),
		.VGA_blank(VGA_BLANK),
		.VGA_CLOCK(VGA_CLK)
	);

endmodule
