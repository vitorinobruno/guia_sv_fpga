module clkdiv #(parameter DIV = 500_000) (
	input  logic clk_in,
	input  logic rst,
	output logic clk_out
);
	logic [$clog2(DIV)-1:0] cnt;

	always_ff @(posedge clk_in or posedge rst) begin
		if (rst) begin
			cnt <= 0;
			clk_out <= 0;
		end else if (cnt == DIV/2-1) begin
			cnt <= 0;
			clk_out <= ~clk_out;
		end else begin
			cnt <= cnt + 1;
		end
	end
endmodule
