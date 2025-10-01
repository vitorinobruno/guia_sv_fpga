module bcd #(parameter N = 4) (
	input logic [7:0] count,
	output logic [6:0] sete_seg1,
	output logic [6:0] sete_seg2
);
	mux #(N) M1 (
		.soma (soma),
		.sub (sub),
		.sel (sel),
		.out (out)
	);
	
	logic [3:0] unidades, dezenas;
    
	always_comb begin
		dezenas = 4'd0;
		unidades = 4'd0;
        
	for (int i = 0; i < 7; i++) begin
		if (dezenas >= 5) dezenas += 3;
		if (unidades >= 5) unidades += 3;

		dezenas = dezenas << 1;
		dezenas[0] = unidades[3];
		unidades = unidades << 1;
		unidades[0] = count[7-i];
		end
	end

	always_comb begin
		sete_seg1 = dec_para7seg(unidades);
		sete_seg2 = dec_para7seg(dezenas);
	end

	function logic [6:0] dec_para7seg(input logic [N-1:0] out);
		case (out)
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
