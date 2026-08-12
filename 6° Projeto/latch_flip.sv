module latch_flip (
	input logic y1,
	input logic y2,
	input logic clk, 
	input logic sel,
	output logic [6:0] sete_seg1,
	output logic [6:0] sete_seg2,
	output logic [2:0] LED
);
	logic Q_dl, Q_ff;
	logic Q, Qn;
	logic D;

	assign D = ~y1;

	always_latch begin //Latch D 
		if (sel == 1'b0) begin
			if (y2) 
				Q_dl = ~y1; 
		end
	end

	always_ff @(posedge clk) begin //Flip-Flop D
		if (sel == 1'b1)
			Q_ff <= D;
	end
	
	always_comb begin
		case(sel)
			1'b0: Q = Q_dl;
			1'b1: Q = Q_ff;
				default: Q = 0;
		endcase
	end
	assign Qn  = ~Q;
	assign LED = {sel,y1,y2};
	
	always_comb begin
		case(Q)
			1'b0: sete_seg1 = 7'b0000001;
			1'b1: sete_seg1 = 7'b1001111;
				default: sete_seg1 = 7'b1111111;
		endcase
	
		if(sel==1'b0) begin
			case(Qn)
				1'b0: sete_seg2 = 7'b0000001;
				1'b1: sete_seg2 = 7'b1001111;
					default: sete_seg2 = 7'b1111111;
			endcase
	end else begin
			sete_seg2 = 7'b1111111;
		end
	end
endmodule
