module bcd_hex (
    input logic [15:0] count,         // valor vindo do contador externo
    output logic [6:0] sete_seg1,     // Unidade
    output logic [6:0] sete_seg2,     // Dezena
    output logic [6:0] sete_seg3,     // Centena
    output logic [6:0] sete_seg4      // Milhar
);

    logic [3:0] digitos0, digitos1, digitos2, digitos3;

    // Separar os 4 nibbles do valor recebido
    assign digitos0 = count[3:0];
    assign digitos1 = count[7:4];
    assign digitos2 = count[11:8];
    assign digitos3 = count[15:12];

    // Conversão para 7 segmentos
    always_comb begin
        sete_seg1 = hex_para7seg(digitos0);
        sete_seg2 = hex_para7seg(digitos1);
        sete_seg3 = hex_para7seg(digitos2);
        sete_seg4 = hex_para7seg(digitos3);
    end

    // Função de conversão hexadecimal para 7 segmentos
    function logic [6:0] hex_para7seg(input logic [3:0] val);
        case (val)
            4'd0: hex_para7seg = 7'b0000001;
            4'd1: hex_para7seg = 7'b1001111;
            4'd2: hex_para7seg = 7'b0010010;
            4'd3: hex_para7seg = 7'b0000110;
            4'd4: hex_para7seg = 7'b1001100;
            4'd5: hex_para7seg = 7'b0100100;
            4'd6: hex_para7seg = 7'b0100000;
            4'd7: hex_para7seg = 7'b0001111;
            4'd8: hex_para7seg = 7'b0000000;
            4'd9: hex_para7seg = 7'b0000100;
            4'd10: hex_para7seg = 7'b0001000;
            4'd11: hex_para7seg = 7'b1100000;
            4'd12: hex_para7seg = 7'b0110001;
            4'd13: hex_para7seg = 7'b1000010;
            4'd14: hex_para7seg = 7'b0110000;
            4'd15: hex_para7seg = 7'b0111000;
					default: hex_para7seg = 7'b1111111;
        endcase
    endfunction
endmodule
