module SN_HEX (
	input [3:0] sw012, 
	input sw,
	output logic[6:0]sete_seg1,
	output logic[6:0]sete_seg2,
	output logic[6:0]sete_seg3,
	output logic[6:0]sete_seg4,
	output logic [4:0] LED
);

	assign LED={sw012,sw};
	 	
always_comb begin

	sete_seg1 = 7'b1111111;
	sete_seg2 = 7'b1111111;
	sete_seg3 = 7'b1111111;
	sete_seg4 = 7'b1111111;

	case(sw) 
		1'b0:begin 	
			case(sw012)
				0: sete_seg1 = 7'b0000001;
				1: sete_seg1 = 7'b1001111;
				2: sete_seg1 = 7'b0010010;
				3: sete_seg1 = 7'b0000110;
				4: sete_seg1 = 7'b1001100;
				5: sete_seg1 = 7'b0100100;
				6: sete_seg1 = 7'b0100000;
				7: sete_seg1 = 7'b0001111;
				8: sete_seg1 = 7'b0000000;
				9: sete_seg1 = 7'b0000100;
				10: sete_seg1 = 7'b0001000;
				11: sete_seg1 = 7'b1100000;
				12: sete_seg1 = 7'b0110001;
				13: sete_seg1 = 7'b1000010;
				14: sete_seg1 = 7'b0110000;
				15: sete_seg1 = 7'b0111000;
				default: sete_seg1 = 7'b1111111;
			endcase		
		end 
		
		1'b1:begin 
			case(sw012)
				4'b0000: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b0000001;
				end
				4'b0001: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b0000001;
				end
				4'b0010: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b0000001;
				end
				4'b0011: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b0000001;
				end
				4'b0100: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b0000001;
				end
				4'b0101: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b0000001;
				end
				4'b0110: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b0000001;
				end
				4'b0111: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b0000001;
				end
				4'b1000: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b1001111;
				end
				4'b1001: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b1001111;
				end
				4'b1010: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b1001111;
				end
				4'b1011: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b0000001;
					sete_seg4 = 7'b1001111;
				end
				4'b1100: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b1001111;
				end
				4'b1101: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b0000001;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b1001111;
				end
				4'b1110: begin
					sete_seg1 = 7'b0000001;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b1001111;
				end
				4'b1111: begin
					sete_seg1 = 7'b1001111;
					sete_seg2 = 7'b1001111;
					sete_seg3 = 7'b1001111;
					sete_seg4 = 7'b1001111;
				end
				default: begin
					sete_seg1 = 7'b1111111;
					sete_seg2 = 7'b1111111;
					sete_seg3 = 7'b1111111;
					sete_seg4 = 7'b1111111;
					end
				endcase
			end
		endcase
	end
endmodule
