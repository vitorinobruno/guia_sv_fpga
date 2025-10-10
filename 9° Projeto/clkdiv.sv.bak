module clkdiv (
	input logic clk_in,
	input logic rst,
	output logic clk
);

	logic[24:0] cont;
		always_ff @ (posedge clk_in)
			if ( cont < 25000000 ) 
			cont <= cont + 1;
		else begin cont <= 0;
			clk <=~ clk;
	end
endmodule
