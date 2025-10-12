module LCD (
	CLOCK_50,
	LCD_ON,
	LCD_BLON,
	LCD_RW,
	LCD_EN,
	LCD_RS,
	LCD_DATA
);

	input CLOCK_50;
	
	inout [7:0] LCD_DATA;
	
	output LCD_ON;
	output LCD_BLON;
	output LCD_RW;
	output LCD_EN;
	output LCD_RS;
	
	wire DLY_RST;

	assign LCD_ON	 =	1'b1;
	assign LCD_BLON =	1'b1;
	
	reset R0	(
		.iCLK(CLOCK_50),
		.oRESET(DLY_RST));

	LCD_texto L0 (
		.iCLK(CLOCK_50),
		.iRST_N(DLY_RST),
		.LCD_DATA(LCD_DATA),
		.LCD_RW(LCD_RW),
		.LCD_EN(LCD_EN),
		.LCD_RS(LCD_RS)	
	);

endmodule
