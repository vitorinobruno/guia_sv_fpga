module calculadora #(parameter N=6)(
	input logic [N-1:0] b,
	input logic [N-1:0] a,
	input logic [2:0] sel, 
	output logic [6:0] sete_seg1,
	output logic [6:0] sete_seg2,
	output logic [6:0] sete_seg3,
	output logic [6:0] sete_seg4,
	output logic [6:0] sete_seg5,
	output logic [6:0] sete_seg6,
	output logic [6:0] sete_seg7,
	output logic [6:0] sete_seg8,
	output logic [11:0] LED,
	output logic [2:0] LED1,
	output logic [N:0] resultado
);
	assign LED={b,a};
	assign LED1= sel;
	
	logic [15:0] valor_display;
    
	always_comb begin
		case (sel) 
			3'b000:begin
			resultado <= (a | b);		// OR
			sete_seg4 <= 7'b1111111;
			end 
			3'b001: begin
			resultado <= (a + b);		// SOMA
			sete_seg4 <= 7'b1111111;
			end 
			3'b010: begin
			if (b>=a)begin 
			resultado <= (b - a);		// SUBTRAÇÃO
			sete_seg4 <= 7'b1111111;
			end
			else begin 
			resultado <= (a - b);		// SINAL NEGATIVO
			sete_seg4 <= 7'b1111110; 
				end 
			end
			3'b011: begin
			resultado <= (a & b);		// AND
			sete_seg4 <= 7'b1111111;
			end 
			3'b100: begin
			resultado <= (a << 1);		// SHIFT ESQUERDA
			sete_seg4 <= 7'b1111111;
			end
			3'b101: begin
			resultado <= (a >> 1);		// SHIFT DIREITA
			sete_seg4 <= 7'b1111111;
			end
			3'b110: begin
			resultado <= (a ^ b);		// XOR
			sete_seg4 <= 7'b1111111;
			end
			3'b111: begin
			resultado <= ~(a & b);		// NAND
			sete_seg4 <= 7'b1111111;
			end
				default: begin
				resultado <= 6'b0;
				sete_seg4 <= 7'b1111111;
				end
		endcase
	end

	assign valor_display = {9'b0, resultado};
	
	bcd_dec disp_a (
		.count({12'b0, a}),
		.sete_seg1(sete_seg5),
		.sete_seg2(sete_seg6),
		.sete_seg3()
	);

	bcd_dec disp_b (
		.count({12'b0, b}),
		.sete_seg1(sete_seg7),
		.sete_seg2(sete_seg8),
		.sete_seg3()
	);
	
	bcd_dec disp_resultado (
		.count(valor_display),
		.sete_seg1(sete_seg1),
		.sete_seg2(sete_seg2),
		.sete_seg3(sete_seg3)
	);

endmodule
