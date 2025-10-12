module genius_fpga (
	input logic CLOCK_50,
	input logic [3:0] KEY,
	input logic SW,
	input logic SW2,
	output logic [17:0] LEDR,
	output logic [3:0] LEDG
);

	parameter INITIAL_DIV_VAL = 25'd10_000_000;
	parameter MIN_DIV_VAL = 25'd2_000_000;
	parameter DIV_DECREMENT = 25'd500_000;

	logic [3:0] key_sync, key_db;
	logic game_start;
	logic reset_n;
	assign reset_n =SW2;
	assign game_start = SW;
	
    
	always_ff @(posedge CLOCK_50 or negedge reset_n) begin
		if (!reset_n) begin
			key_sync <= 4'b1111;
		end else begin
			key_sync <= KEY;
		end
	end
    
	genvar i;
	generate
		for (i = 0; i < 4; i = i + 1) begin : debounce
			logic [7:0] db_reg;
 
			always_ff @(posedge CLOCK_50 or negedge reset_n) begin
				if (!reset_n) begin
					db_reg <= 8'hFF;
					key_db[i] <= 1'b1;
				end else begin
					db_reg <= {db_reg[6:0], key_sync[i]};
						if (&db_reg) key_db[i] <= 1'b1;
							else if (~|db_reg) key_db[i] <= 1'b0;
				end
			end
		end
	endgenerate
    
	logic [3:0] key_pressed;
	logic [3:0] key_prev;
    
	always_ff @(posedge CLOCK_50 or negedge reset_n) begin
		if (!reset_n) begin
			key_prev <= 4'b1111;
		end else begin
			key_prev <= key_db;
		end
	end
    
	assign key_pressed = key_prev & ~key_db;

	logic [24:0] div_val;
	logic [24:0] cnt;
	logic slow_clk;
	logic slow_clk_rise;

	typedef enum logic [2:0] { //Estados
		IDLE,
		SHOW_SEQ,
		WAIT_INPUT,
		CHECK_INPUT,
		NEXT_LEVEL,
		GAME_OVER,
		WIN
	} state_t;

	state_t state, next_state;

	logic [1:0] seq_mem [0:31]; //Mémoria
	logic [5:0] seq_len;
	logic [5:0] seq_index;
	logic [1:0] player_input;
	logic [5:0] input_index;
    
	logic [31:0] lfsr; //Gerador de pseudoaleatorio
	logic [1:0] rand_val;
	logic lfsr_enable;
    
	assign lfsr_enable = 1'b1;
    
	always_ff @(posedge CLOCK_50 or negedge reset_n) begin
		if (!reset_n) begin
			lfsr <= 32'hACE1_1337;
		end else if (lfsr_enable) begin
			lfsr <= {lfsr[30:0], lfsr[31] ^ lfsr[29] ^ lfsr[25] ^ lfsr[23] ^ lfsr[21] ^ lfsr[19]};
			rand_val <= lfsr[2:0] ^ lfsr[7:6] ^ lfsr[15:14] ^ lfsr[23:22] ^ lfsr[31:30];
		end
	end

	logic show_led;
	
	always_ff @(posedge CLOCK_50 or negedge reset_n) begin //FSM principal
		if (!reset_n) begin
			state <= IDLE;
			cnt <= 0;
			slow_clk <= 0;
			div_val <= INITIAL_DIV_VAL;
			seq_len <= 0;
			seq_index <= 0;
			input_index <= 0;
			LEDG <= 4'b0000;
			LEDR <= 18'b000000000000000000;
			show_led <= 0;
			player_input <= 2'b00;
		end else begin
			if (state != IDLE && !game_start) begin
				state <= IDLE;
				LEDG <= 4'b0000;
				LEDR <= 18'b000000000000000000;
			end else begin
				if (cnt >= div_val-1) begin
					cnt <= 0;
					slow_clk <= ~slow_clk;
					slow_clk_rise <= ~slow_clk;
				end else begin
					cnt <= cnt + 1;
					slow_clk_rise <= 0;
				end

		state <= next_state;

		case (state)
			IDLE: begin
				if (game_start) begin
					seq_len <= 1;
					seq_mem[0] <= rand_val;
					seq_index <= 0;
					input_index <= 0;
					div_val <= INITIAL_DIV_VAL;
					LEDG <= 4'b0000;
					LEDR <= 18'b000000000000000001;
				end else begin
					LEDR <= 18'b000000000000000000;
					LEDG <= 4'b0000;
					end
			end
                    
			SHOW_SEQ: begin
				if (slow_clk_rise) begin
					show_led <= ~show_led;         
						if (show_led) begin
							if (seq_index < seq_len - 1) begin
								seq_index <= seq_index + 1;
							end else begin
								seq_index <= 0;
							end
						end
				end
					LEDG <= show_led ? (4'b0001 << seq_mem[seq_index]) : 4'b0000;
			end
                    
			WAIT_INPUT: begin
				LEDG <= 4'b0000;
					if (key_pressed[0]) player_input <= 2'b00;
						else if (key_pressed[1]) player_input <= 2'b01;
							else if (key_pressed[2]) player_input <= 2'b10;
								else if (key_pressed[3]) player_input <= 2'b11;
			end
                    
			CHECK_INPUT: begin
				LEDG <= (4'b0001 << player_input); 
					if (player_input == seq_mem[input_index]) begin
						if (input_index < seq_len - 1) begin
							input_index <= input_index + 1;
						end else begin
							input_index <= 0;
						end
							end else begin
								LEDR[0] <= 1'b1;
							end
			end
                    
			NEXT_LEVEL: begin
				if (seq_len < 32) begin
					seq_len <= seq_len + 1;
					seq_mem[seq_len] <= rand_val;
				end
					input_index <= 0;
				if (div_val > MIN_DIV_VAL + DIV_DECREMENT) begin
					div_val <= div_val - DIV_DECREMENT;
				end else begin
					div_val <= MIN_DIV_VAL;
			end
				
			LEDR[17:0] <= {17{1'b0}};
				if (seq_len < 18) begin //AQUI CONTROLA A QUANTIDADE DE LED
					LEDR[seq_len] <= 1'b1;
				end else begin
					LEDR <= {18{1'b0}};
					LEDR[seq_len % 18] <= 1'b1;
				end
			end
                    
			GAME_OVER: begin
				if (slow_clk) begin
					LEDG <= 4'b1111;
					LEDR <= 18'b111111111111111111;
				end else begin
					LEDG <= 4'b0000;
				end
			end
                    
			WIN: begin
				if (slow_clk_rise) begin
					LEDG <= {LEDG[2:0], LEDG[3]};
					LEDR <= {LEDR[17:0], LEDR[17]};
						end
					end
				endcase
			end
		end
	end

	always_comb begin //Próximo estado
		if (!game_start && state != IDLE) begin
			next_state = IDLE;
		end else begin
			next_state = state;
            
		case (state)
			IDLE: 
				if (game_start) next_state = SHOW_SEQ;
                
			SHOW_SEQ: 
				if (slow_clk_rise && show_led && seq_index == seq_len - 1)
					next_state = WAIT_INPUT;
                
			WAIT_INPUT: 
				if (key_pressed != 4'b0000) 
					next_state = CHECK_INPUT;
                
			CHECK_INPUT: begin
				if (player_input == seq_mem[input_index]) begin
					if (input_index == seq_len - 1) begin
						next_state = (seq_len == 20) ? WIN : NEXT_LEVEL; //Depois da 20° fase, você ganha!!
					end else begin
						next_state = WAIT_INPUT;
						end
					end else begin
						next_state = GAME_OVER;
						end
					end
                
				NEXT_LEVEL: next_state = SHOW_SEQ;
				GAME_OVER: next_state = GAME_OVER;
				WIN: next_state = WIN;
					default: next_state = IDLE;
			endcase
		end
	end
endmodule
