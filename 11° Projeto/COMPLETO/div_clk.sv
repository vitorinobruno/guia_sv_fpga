module div_clk (
	input logic clk_in,
	input logic reset,
	output logic clk
);

	logic [25:0] contador;

	always_ff @(posedge clk_in or negedge reset) begin
		if (!reset) begin
			contador <= 0;
			clk <= 0;
		end else if (contador == 25_000_000) begin
			contador <= 0;
			clk <= ~clk;
		end else begin
			contador <= contador + 1;
		end
	end
endmodule
