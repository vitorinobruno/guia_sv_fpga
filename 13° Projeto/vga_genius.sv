module vga_genius (
	input wire clk,
	input wire reset_n,
	input wire [3:0] LEDG,
	output logic [7:0] red,
	output logic [7:0] green,
	output logic [7:0] blue,
	output logic hsync,
	output logic vsync,
	output logic VGA_blank,
	output logic VGA_CLOCK
);

	parameter H_DISPLAY     = 640;
	parameter V_DISPLAY     = 480;
	parameter H_FRONT_PORCH = 16;
	parameter H_SYNC        = 96;
	parameter H_BACK_PORCH  = 48;
	parameter V_FRONT_PORCH = 10;
	parameter V_SYNC        = 2;
	parameter V_BACK_PORCH  = 33;

	logic [9:0] h_count;
	logic [9:0] v_count;
	logic vga_clk;

	always_ff @(posedge clk or negedge reset_n) begin
		if (!reset_n)
			vga_clk <= 0;
		else
			vga_clk <= ~vga_clk;
	end

	always_ff @(posedge vga_clk or negedge reset_n) begin
		if (!reset_n) begin
			h_count <= 0;
			v_count <= 0;
		end else begin
			if (h_count < (H_DISPLAY + H_FRONT_PORCH + H_SYNC + H_BACK_PORCH - 1))
				h_count <= h_count + 1;
			else begin
				h_count <= 0;
			if (v_count < (V_DISPLAY + V_FRONT_PORCH + V_SYNC + V_BACK_PORCH - 1))
				v_count <= v_count + 1;
			else
				v_count <= 0;
			end
		end
	end

	assign hsync = ~(h_count >= H_DISPLAY + H_FRONT_PORCH && h_count <  H_DISPLAY + H_FRONT_PORCH + H_SYNC);
	assign vsync = ~(v_count >= V_DISPLAY + V_FRONT_PORCH && v_count <  V_DISPLAY + V_FRONT_PORCH + V_SYNC);
	assign VGA_blank = (h_count < H_DISPLAY && v_count < V_DISPLAY);
	assign VGA_CLOCK = vga_clk;

	always_ff @(posedge vga_clk) begin
		if (h_count < H_DISPLAY && v_count < V_DISPLAY) begin
			if (h_count < 200 && v_count < 200 && LEDG[0]) begin //Quadrado amarelo
				red   <= 8'hFF;
				green <= 8'hFF;
				blue  <= 8'h00;
			end

			else if (h_count >= 440 && h_count < 640 && v_count < 200 && LEDG[1]) begin //Quadrado vermelho
				red   <= 8'hFF;
				green <= 8'h00;
				blue  <= 8'h00;
			end

			else if (h_count < 200 && v_count >= 280 && v_count < 480 && LEDG[2]) begin //Quadrado azul
				red   <= 8'h00;
				green <= 8'h00;
				blue  <= 8'hFF;
			end

			else if (h_count >= 440 && h_count < 640 && v_count >= 280 && v_count < 480 && LEDG[3]) begin //Quadrado verde
				red   <= 8'h00;
				green <= 8'hFF;
				blue  <= 8'h00;
			end

			else begin //Fundo preto
				red   <= 8'h00;
				green <= 8'h00;
				blue  <= 8'h00;
			end
			end else begin
				red   <= 8'h00;
				green <= 8'h00;
				blue  <= 8'h00;
		end
	end
endmodule
