module semaforo (
	input logic CLOCK_50,
	input logic KEY0,
	output logic LEDR0,
	output logic LEDR1, 
	output logic LEDR2,
	output logic LEDG0,
	output logic LEDG1,
	output logic LEDG2,
	output logic LED
);

	logic clk_lento;
	logic reset;
    
	assign reset = KEY0;
	assign LED = ~reset; 
    
	div_clk D1 (
		.clk_in(CLOCK_50),
		.reset(reset),
		.clk(clk_lento)
	);
	 
	typedef enum logic [2:0] {VERDE_A, AMARELO_A, VERMELHO_DUPLO,VERMELHO_DUPLO2, VERDE_B, AMARELO_B} state_t;
	state_t estado;
    
	logic [7:0] timer;

	always_ff @(posedge clk_lento, negedge reset) begin
		if (~reset) begin
			estado <= VERMELHO_DUPLO;
			timer <= 0;
				{LEDR0, LEDR1, LEDR2} <= 3'b000;
				{LEDG0, LEDG1, LEDG2} <= 3'b000;
		end else begin
			timer <= timer + 1;     
				{LEDR0, LEDR1, LEDR2} <= 3'b000;
				{LEDG0, LEDG1, LEDG2} <= 3'b000;
            
			case (estado)
				VERDE_A: begin
					LEDR2 <= 1;              // VERDE Via A
					LEDG0 <= 1;  				 // VERMELHO Via B
						if (timer >= 5) begin //Tempo real de 5 segundos
							estado <= AMARELO_A;
							timer <= 0;
						end
					end
                
				AMARELO_A: begin
					LEDR1 <= 1;  			  	 // AMARELO Via A
					LEDG0 <= 1;  				 // VERMELHO Via B
						if (timer >= 5) begin //Tempo real de 5 segundos
							estado <= VERMELHO_DUPLO;
							timer <= 0;
						end
					end

				VERMELHO_DUPLO: begin
					LEDR0 <= 1;  				 // VERMELHO Via A
					LEDG0 <= 1; 				 // VERMELHO Via B
						if (timer >= 0) begin //Tempo real de 1 segundo
							estado <= VERDE_B;
							timer <= 0;
						end
					end
					
				VERMELHO_DUPLO2: begin
					LEDR0 <= 1;  				 // VERMELHO Via A
					LEDG0 <= 1;  				 // VERMELHO Via B
						if (timer >= 0) begin //Tempo real de 1 segundo
							estado <= VERDE_A;
							timer <= 0;
						end
					end
                
				VERDE_B: begin
					LEDR0 <= 1;  				 // VERMELHO Via A
					LEDG2 <= 1;  				 // VERDE Via B
						if (timer >= 5) begin //Tempo real de 5 segundos
							estado <= AMARELO_B;
							timer <= 0;
						end
					end
                
				AMARELO_B: begin
					LEDR0 <= 1;  				 // VERMELHO Via A
					LEDG1 <= 1; 				 // AMARELO Via B
						if (timer >= 5) begin //Tempo real de 5 segundos
							estado <= VERMELHO_DUPLO2;
							timer <= 0;
						end
					end
				endcase
			end
		end

endmodule
