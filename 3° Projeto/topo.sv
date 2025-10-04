module topo #(parameter N=3) (
	input logic [N-1:0] a,
	input logic [N-1:0] b,
	input logic sel,
	output logic [6:0] sete,
	output logic [N-1:0] LEDa,
	output logic [N-1:0] LEDb,
	output logic LEDs
);
	logic [N:0] soma;
	logic [N:0] sub;
	logic [N:0] out;
	
	assign LEDa = a;
	assign LEDb = b;
	assign LEDs = sel;
	
	mux #(N) M1 (
		.soma (soma),
		.sub (sub),
		.sel (sel),
		.out (out)
	);
	
	soma #(N) S1 (
		.a (a),
		.b (b),
		.soma (soma)
	);
	
	sub #(N) S2 (
		.a (a),
		.b (b),
		.sub (sub)
	);
	
	always_comb begin 
		case (out)
			0: sete = 7'b0000001;
			1: sete = 7'b1001111;
			2: sete = 7'b0010010;
			3: sete = 7'b0000110;
			4: sete = 7'b1001100;
			5: sete = 7'b0100100;
			6: sete = 7'b0100000;
			7: sete = 7'b0001111;
			8: sete = 7'b0000000;
			9: sete = 7'b0000100;
			10: sete = 7'b0001000;
			11: sete = 7'b1100000;
			12: sete = 7'b0110001;
			13: sete = 7'b1000010;
			14: sete = 7'b0110000;
			15: sete = 7'b0111000;
				default: sete = 7'b1111111;
		endcase
	end
endmodule 