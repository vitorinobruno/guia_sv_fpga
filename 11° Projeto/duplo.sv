module duplo (
	input logic clk,
	input logic reset,
	output logic [2:0] ledA,
	output logic [2:0] ledB
);

	logic [2:0] estado;

	always_ff @(posedge clk or negedge reset) begin
		if (!reset)
			estado <= 3'b000;
		else if (estado == 3'b101)
			estado <= 3'b000;
		else
			estado <= estado + 1;
		end
	 
	always_comb begin
		case(estado)
			3'b000: begin ledA=3'b001; ledB=3'b100; end // A Verde, B Vermelho
			3'b001: begin ledA=3'b010; ledB=3'b100; end // A Amarelo, B Vermelho
			3'b010: begin ledA=3'b100; ledB=3'b100; end // A Vermelho, B Vermelho
			3'b011: begin ledA=3'b100; ledB=3'b001; end // A Vermelho, B Verde
			3'b100: begin ledA=3'b100; ledB=3'b010; end // A Vermelho, B Amarelo
			3'b101: begin ledA=3'b100; ledB=3'b100; end // A Vermelho, B Verde	
				default: begin ledA = 3'b100; ledB = 3'b100; end
		endcase
	end
endmodule
