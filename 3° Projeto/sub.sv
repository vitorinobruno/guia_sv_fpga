module sub #(parameter N = 3) (
	input logic [N-1:0] a,
	input logic [N-1:0] b,
	output logic [N:0] sub
);

	always_comb
		sub <= b - a;
endmodule 