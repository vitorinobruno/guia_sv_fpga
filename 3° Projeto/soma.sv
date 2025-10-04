module soma #(parameter N = 3) (
	input logic [N-1:0] a,
	input logic [N-1:0] b,
	output logic [N:0] soma
);

	always_comb 
		soma <= a + b;
endmodule 