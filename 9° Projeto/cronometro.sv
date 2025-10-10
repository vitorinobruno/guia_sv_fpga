module cronometro (
	input  logic clk_in,
	input  logic rst,
	input  logic stop,
	output logic [6:0] seg [7:0],
	output logic [1:0] LED
);

	logic clk_1kHz;
	logic [3:0] ms2, ms3;
	logic [3:0] s0, s1;
	logic [3:0] m0, m1;
	logic [3:0] h0, h1;
	
	assign LED = {rst, ~stop};

	clkdiv #( .DIV(500_000) ) div1 (
		.clk_in(clk_in),
		.rst(rst),
		.clk_out(clk_1kHz)
	);

	always_ff @(posedge clk_1kHz or posedge rst) begin
		if (rst) begin
			ms2 <= 0; ms3 <= 0;
			s0  <= 0; s1  <= 0;
			m0  <= 0; m1  <= 0;
			h0  <= 0; h1  <= 0;
		end else if (stop) begin
			if (ms2 == 9) begin //ms 1° digito
				ms2 <= 0;
			if (ms3 == 9) begin //ms 2° digito
				ms3 <= 0;
			if (s0 == 9) begin //seg 1° digito
				s0 <= 0;
			if (s1 == 5) begin //seg 2° digito
				s1 <= 0;
			if (m0 == 9) begin //min 1° digito
				m0 <= 0;
			if (m1 == 5) begin //min 2° digito
				m1 <= 0;
			if (h0 == 9) begin //hora 1° digito
				h0 <= 0;
			if (h1 == 9) //hora 2° digito
				h1 <= 0;
			else
				h1 <= h1 + 1;
			end else begin
				h0 <= h0 + 1;
				end
			end else begin
				m1 <= m1 + 1;
				end
			end else begin
				m0 <= m0 + 1;
				end
			end else begin
				s1 <= s1 + 1;
				end
			end else begin
				s0 <= s0 + 1;
				end
			end else begin
				ms3 <= ms3 + 1;
				end
			end else begin
				ms2 <= ms2 + 1;
				end
		end
	end

	assign seg[0] = bcd7(ms2);
	assign seg[1] = bcd7(ms3);
	assign seg[2] = bcd7(s0);
	assign seg[3] = bcd7(s1);
	assign seg[4] = bcd7(m0);
	assign seg[5] = bcd7(m1);
	assign seg[6] = bcd7(h0);
	assign seg[7] = bcd7(h1);

	function logic [6:0] bcd7(input logic [3:0] val);
		case (val)
			4'd0: bcd7 = 7'b0000001;
			4'd1: bcd7 = 7'b1001111;
			4'd2: bcd7 = 7'b0010010;
			4'd3: bcd7 = 7'b0000110;
			4'd4: bcd7 = 7'b1001100;
			4'd5: bcd7 = 7'b0100100;
			4'd6: bcd7 = 7'b0100000;
			4'd7: bcd7 = 7'b0001111;
			4'd8: bcd7 = 7'b0000000;
			4'd9: bcd7 = 7'b0000100;
				default: bcd7 = 7'b1111111;
		endcase
	endfunction
endmodule
