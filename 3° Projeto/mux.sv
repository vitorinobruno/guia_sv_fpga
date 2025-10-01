module mux #(parameter N = 3) (
	input logic [N:0] soma,
	input logic [N:0] sub,
	input logic sel,
	output logic [N:0] out
);

	always_comb begin
		if (sel == 1)
			out = soma;
		else
			out = sub;
	end
endmodule 