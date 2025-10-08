module bcd (
	input logic signed [15:0] count,
	output logic [6:0] sete_seg0,
	output logic [6:0] sete_seg1,
	output logic [6:0] sete_seg2,
	output logic [6:0] sete_seg3
);

	logic [15:0] valor;
	logic [3:0] unidades, dezenas, centenas;
	logic negativo;

	assign negativo = (count < 0);
	assign valor = negativo ? -count : count;

	always_comb begin
		centenas = 4'd0;
		dezenas  = 4'd0;
		unidades = 4'd0;
        
		for (int i = 0; i < 16; i++) begin
			if (centenas >= 5) centenas += 3;
			if (dezenas  >= 5) dezenas  += 3;
			if (unidades >= 5) unidades += 3;

			centenas = centenas << 1;
			centenas[0] = dezenas[3];
			dezenas = dezenas << 1;
			dezenas[0] = unidades[3];
			unidades = unidades << 1;
			unidades[0] = valor[15-i];
		end
	end

	always_comb begin
		sete_seg0 = dec_para7seg(unidades);
		sete_seg1 = dec_para7seg(dezenas);
		sete_seg2 = dec_para7seg(centenas);
		sete_seg3 = (negativo) ? 7'b1111110 : 7'b1111111;
	end

	function logic [6:0] dec_para7seg(input logic [3:0] val);
		case (val)
			4'd0: dec_para7seg = 7'b0000001;
			4'd1: dec_para7seg = 7'b1001111;
			4'd2: dec_para7seg = 7'b0010010;
			4'd3: dec_para7seg = 7'b0000110;
			4'd4: dec_para7seg = 7'b1001100;
			4'd5: dec_para7seg = 7'b0100100;
			4'd6: dec_para7seg = 7'b0100000;
			4'd7: dec_para7seg = 7'b0001111;
			4'd8: dec_para7seg = 7'b0000000;
			4'd9: dec_para7seg = 7'b0000100;
				default: dec_para7seg = 7'b1111111;
		endcase
	endfunction

endmodule
