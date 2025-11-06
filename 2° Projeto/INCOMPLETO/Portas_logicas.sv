module Portas_logicas (
	input logic a1,a7,b1,
	output logic y1,y7
);

	assign y1 = (a1 & b1);     // AND 
	assign y7 = ~a7;     		//NOT

endmodule
