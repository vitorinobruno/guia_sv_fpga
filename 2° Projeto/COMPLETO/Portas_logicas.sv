module Portas_logicas (
	input logic a1,a2,a3,a4,a5,a6,a7,b1,b2,b3,b4,b5,b6, 
	output logic y1,y2,y3,y4,y5,y6,y7
);

	assign y1 = (a1 & b1);     // AND 
	assign y2 = (a2 | b2);     // OR 
	assign y3 = (a3 ^ b3);     // XOR 
	assign y4 = ~(a4 & b4);    // NAND
	assign y5 = ~(a5 | b5);    // NOR
	assign y6 = a6 ~^ b6;		//XNOR
	assign y7 = ~a7;     		//NOT

endmodule
