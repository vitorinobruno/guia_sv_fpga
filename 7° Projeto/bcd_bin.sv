module bcd_bin (
    input logic [3:0] contador,
    output logic [6:0] sete_seg1, // bit 0
    output logic [6:0] sete_seg2, // bit 1
    output logic [6:0] sete_seg3, // bit 2
    output logic [6:0] sete_seg4  // bit 3
);

    always_comb begin
        sete_seg1 = bit_para_7seg(contador[0]);
        sete_seg2 = bit_para_7seg(contador[1]);
        sete_seg3 = bit_para_7seg(contador[2]);
        sete_seg4 = bit_para_7seg(contador[3]);
    end

    function logic [6:0] bit_para_7seg(input logic val);
        case (val)
            1'b0: bit_para_7seg = 7'b0000001; // representa '0'
            1'b1: bit_para_7seg = 7'b1001111; // representa '1'
            default: bit_para_7seg = 7'b1111111;
        endcase
    endfunction
endmodule
