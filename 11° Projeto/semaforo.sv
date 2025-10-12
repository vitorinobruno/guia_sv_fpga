module semaforo (
	input logic clk_in,
	input logic reset,
	output logic [2:0] ledA,
	output logic [2:0] ledB,
	output logic LED
);

	logic clk_lento;
	
	assign LED = ~reset;
	
	div_clk d1(
		.clk_in(clk_in),
		.reset(reset),
		.clk(clk_lento)
	);

	duplo d2(
		.clk(clk_lento),
		.reset(reset),
		.ledA(ledA),
		.ledB(ledB)
	);
endmodule
