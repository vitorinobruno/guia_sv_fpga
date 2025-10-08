module contador (
	input logic clk,
	input logic rst,
	input logic key0,
	input logic key1,
	output logic [6:0] HEX0,
	output logic [6:0] HEX1,
	output logic [6:0] HEX2,
	output logic [6:0] HEX3,
	output logic [2:0] LED
);

	logic signed [15:0] contador_val;
	logic key0_logica, key1_logica;
	
	assign LED = {rst,key0,key1};

	clkdiv C1 (
		.clk (clk),
		.rst (rst),
		.key_in (key0),
		.pulso (key0_logica)
	);

	clkdiv C2 (
		.clk (clk),
		.rst (rst),
		.key_in (key1),
		.pulso (key1_logica)
	);

	always_ff @(posedge clk or negedge rst) begin
		if (!rst)
			contador_val <= 0;
		else begin
			if (key0_logica && contador_val < 999)
				contador_val <= contador_val + 1;
			else if (key1_logica && contador_val > -999)
				contador_val <= contador_val - 1;
			end
		end

	bcd B1 (
		.count (contador_val),
		.sete_seg0 (HEX0),
		.sete_seg1 (HEX1),
		.sete_seg2 (HEX2),
		.sete_seg3 (HEX3)
	);

endmodule
