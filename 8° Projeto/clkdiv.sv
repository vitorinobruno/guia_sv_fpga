module clkdiv (
	input	logic clk,
	input	logic rst,
	input	logic key_in,
	output logic pulso
);

	logic key0, key1;

	always_ff @(posedge clk or negedge rst) begin
		if (!rst) begin
			key0 <= 1'b1;
			key1 <= 1'b1;
		end else begin
			key0 <= key_in;
			key1 <= key0;
		end
	end

	assign pulso = (key1 == 1'b1) && (key0 == 1'b0);

endmodule
