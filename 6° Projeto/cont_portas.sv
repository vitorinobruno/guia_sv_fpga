module cont_portas (
input logic [3:0] SW,
output logic [6:0]sete_seg,
output logic [3:0] LED
);

	assign LED=SW;
	logic A,B,C,D;
	
	assign A= SW[3];
	assign B= SW[2];
	assign C= SW[1];
	assign D= SW[0];

	assign sete_seg[6] =~((C&(~D))|((~B)&(~D))|(B&C)|((~A)&C)|((~A)&B&D)|(A&(~B)&(~C))|(A&(~C)&(~D)));			//A 
	assign sete_seg[5] =~(((~B)&(~D))|((~A)&(~B))|((~A)&(~C)&(~D))|((~A)&C&D)|(A&(~C)&D));						   //B
	assign sete_seg[4] =~((A&(~B))|((~A)&B)|((~C)&D)|((~A)&(~C))|((~A)&D));											   //C
	assign sete_seg[3] =~((A&(~C))|(A&(~B)&D)|(B&(~C)&D)|(B&C&(~D))|((~A)&(~B)&C)|((~A)&(~B)&(~D)));			//D 
	assign sete_seg[2] =~((~B)&(~D)|(A&B)|(C&(~D))|(A&C&D));																   //E
	assign sete_seg[1] =~(((~C)&(~D))|(A&(~B))|(A&C)|(B&C&(~D))|((~A)&B&(~C)));										//F
	assign sete_seg[0] =~((A&(~B))|(C&(~D))|(A&D)|((~A)&B&(~C))|((~A)&(~B)&C));										//G

endmodule
