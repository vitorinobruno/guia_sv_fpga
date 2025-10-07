module cont_hex_bin (
    input logic clk_in,
    input logic rst,
    input logic sw,
    output logic [6:0] sete_seg1,
    output logic [6:0] sete_seg2,
    output logic [6:0] sete_seg3,
    output logic [6:0] sete_seg4,
	 output logic [1:0] LED
);

	assign LED = {sw,rst};
	
	logic clk;
	logic [15:0] count;
	logic [6:0] hex1, hex2, hex3, hex4;
	logic [6:0] bin1, bin2, bin3, bin4;

	clkdiv DIV (
		.clk_in(clk_in),
		.clk(clk)
	);
	
	always_ff @(posedge clk or posedge rst) begin
		if (rst)
			count <= 16'd0;
		else
			count <= count + 1;
	end

	bcd_hex HEX (
		.count(count[15:0]),
		.sete_seg1(hex1),
		.sete_seg2(hex2),
		.sete_seg3(hex3),
		.sete_seg4(hex4)
		);
		
	bcd_bin BIN (
		.contador(count[3:0]),
		.sete_seg1(bin1),
		.sete_seg2(bin2),
		.sete_seg3(bin3),
		.sete_seg4(bin4)
		);
	always_comb begin
		case(sw)
			1'b0: begin
				sete_seg1 = hex1;
				sete_seg2 = hex2;
				sete_seg3 = hex3;
				sete_seg4 = hex4;
			end
				1'b1: begin
					sete_seg1 = bin1;
					sete_seg2 = bin2;
					sete_seg3 = bin3;
					sete_seg4 = bin4;
				end
					default: begin
						sete_seg1 = 7'b1111111;
						sete_seg2 = 7'b1111111;
						sete_seg3 = 7'b1111111;
						sete_seg4 = 7'b1111111;
					end
			endcase
		end
endmodule
