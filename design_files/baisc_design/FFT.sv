module FFT (
	input clk,    // Clock
	input rst_n,  // synchronous reset active low
	/*Real inputs */
	input  reg signed [11:0] x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,
	/*img inputs */
	input  reg signed [11:0] x_j0,x_j1,x_j2,x_j3,x_j4,x_j5,x_j6,x_j7,
	/*Real outputs */
	output reg signed [11:0] X_R0_reg,X_R1_reg,X_R2_reg,X_R3_reg,X_R4_reg,X_R5_reg,X_R6_reg,X_R7_reg,
	/*img outputs */
	output reg signed [11:0] X_j0_reg,X_j1_reg,X_j2_reg,X_j3_reg,X_j4_reg,X_j5_reg,X_j6_reg,X_j7_reg

);

wire signed [11:0] EE_R0,EE_R1,EE_R0_reg,EE_R1_reg  ;
wire signed [11:0] EE_j0,EE_j1,EE_j0_reg,EE_j1_reg 	; 
wire signed [11:0] EO_R0,EO_R1,EO_R0_reg,EO_R1_reg  ;
wire signed [11:0] EO_j0,EO_j1,EO_j0_reg,EO_j1_reg  ;
wire signed [11:0] OE_R0,OE_R1,OE_R0_reg,OE_R1_reg  ;
wire signed [11:0] OE_j0,OE_j1,OE_j0_reg,OE_j1_reg  ;
wire signed [11:0] OO_R0,OO_R1,OO_R0_reg,OO_R1_reg  ;
wire signed [11:0] OO_j0,OO_j1,OO_j0_reg,OO_j1_reg  ;
wire signed [11:0] E_R0,E_R1,E_R2,E_R3,E_R0_reg,E_R1_reg,E_R2_reg,E_R3_reg ; 
wire signed [11:0] E_j0,E_j1,E_j2,E_j3,E_j0_reg,E_j1_reg,E_j2_reg,E_j3_reg ;

wire signed [11:0] O_R0,O_R1,O_R2,O_R3,O_R0_reg,O_R1_reg,O_R2_reg,O_R3_reg;
wire signed [11:0] O_j0,O_j1,O_j2,O_j3,O_j0_reg,O_j1_reg,O_j2_reg,O_j3_reg;

wire signed [11:0] X_R0,X_R1,X_R2,X_R3,X_R4,X_R5,X_R6,X_R7;
wire signed [11:0] X_j0,X_j1,X_j2,X_j3,X_j4,X_j5,X_j6,X_j7;

/*twiddle factors*/
localparam signed [11:0] W0_8_R = 12'b00_1000000000;  // Q2.10   1
localparam signed [11:0] W0_8_j = 12'b00_0000000000;  // Q2.10   0


localparam signed [11:0] W1_8_R = 12'b0_10110101000;  // Q1.11   0.7071
localparam signed [11:0] W1_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
								  

localparam signed [11:0] W2_8_R = 12'b0_00000000000;  // Q1.11   0
localparam signed [11:0] W2_8_j = 12'b1_00000000000;  // Q1.11   -1j


localparam signed [11:0] W3_8_R = 12'b1_01001011000;  // Q1.11 	-0.7071
localparam signed [11:0] W3_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j


butterfly2 but2_1(
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(x_R0),.b2_x_R1(x_R4),	     	  // Real part of  x   (Q5.7)
	.b2_x_j0(x_j0),.b2_x_j1(x_j4),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(EE_R0),.b2_y_R1(EE_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(EE_j0),.b2_y_j1(EE_j1)	  			  		  // img part of   y   (Q6.6) (+)	
);


butterfly2 but2_2(
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(x_R2),.b2_x_R1(x_R6),	      	  // Real part of  x   (Q5.7)
	.b2_x_j0(x_j2),.b2_x_j1(x_j6),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(EO_R0),.b2_y_R1(EO_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(EO_j0),.b2_y_j1(EO_j1)		  			  		  // img part of   y   (Q6.6) (+)	
);

butterfly2 but2_3(
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(x_R1),.b2_x_R1(x_R5),	      	  // Real part of  x   (Q5.7)
	.b2_x_j0(x_j1),.b2_x_j1(x_j5),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(OE_R0),.b2_y_R1(OE_R1),  		              // Real part of  y   (Q6.6) (+)
	.b2_y_j0(OE_j0),.b2_y_j1(OE_j1)	  			          // img part of   y   (Q6.6) (+)	
);

butterfly2 but2_4(
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(x_R3),.b2_x_R1(x_R7),	    	  // Real part of  x   (Q5.7)
	.b2_x_j0(x_j3),.b2_x_j1(x_j7),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(OO_R0),.b2_y_R1(OO_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(OO_j0),.b2_y_j1(OO_j1)		  			  		  // img part of   y   (Q6.6) (+)	
);

/*
regester_module reg_1 (
 .clk(clk),    // Clock
 .rst_n(rst_n),  // Asynchronous reset active low
 .x_R0(EE_R0),.x_R1(EE_R1),.x_R2(EO_R0),.x_R3(EO_R1),.x_R4(OE_R0),.x_R5(OE_R1),.x_R6(OO_R0),.x_R7(OO_R1),
 .x_j0(EE_j0),.x_j1(EE_j1),.x_j2(EO_j0),.x_j3(EO_j1),.x_j4(OE_j0),.x_j5(OE_j1),.x_j6(OO_j0),.x_j7(OO_j1),
 .y_R0(EE_R0_reg),.y_R1(EE_R1_reg),.y_R2(EO_R0_reg),.y_R3(EO_R1_reg),.y_R4(OE_R0_reg),.y_R5(OE_R1_reg),.y_R6(OO_R0_reg),.y_R7(OO_R1_reg),
 .y_j0(EE_j0_reg),.y_j1(EE_j1_reg),.y_j2(EO_j0_reg),.y_j3(EO_j1_reg),.y_j4(OE_j0_reg),.y_j5(OE_j1_reg),.y_j6(OO_j0_reg),.y_j7(OO_j1_reg)
);
*/


butterfly4 but4_1(	
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low    					  // img part of   y   (Q6.6) (+)
    .b4_x_R0(EE_R0),.b4_x_R1(EE_R1),.b4_x_R2(EO_R0),.b4_x_R3(EO_R1),
    .b4_x_j0(EE_j0),.b4_x_j1(EE_j1),.b4_x_j2(EO_j0),.b4_x_j3(EO_j1),
    .b4_y_R0(E_R0),.b4_y_R1(E_R1),.b4_y_R2(E_R2),.b4_y_R3(E_R3),
    .b4_y_j0(E_j0),.b4_y_j1(E_j1),.b4_y_j2(E_j2),.b4_y_j3(E_j3) 
);


butterfly4 but4_2(	
	.clk(clk),    				  		  // Clock
	.rst_n(rst_n),  			  		  // Asynchronous reset active low	  
	.b4_x_R0(OE_R0),.b4_x_R1(OE_R1),.b4_x_R2(OO_R0),.b4_x_R3(OO_R1),
    .b4_x_j0(OE_j0),.b4_x_j1(OE_j1),.b4_x_j2(OO_j0),.b4_x_j3(OO_j1),
    .b4_y_R0(O_R0),.b4_y_R1(O_R1),.b4_y_R2(O_R2),.b4_y_R3(O_R3),
    .b4_y_j0(O_j0),.b4_y_j1(O_j1),.b4_y_j2(O_j2),.b4_y_j3(O_j3)  					  

);

/*
regester_module reg_2 (
 .clk(clk),    // Clock
 .rst_n(rst_n),  // Asynchronous reset active low

 .x_R0(E_R0),.x_R1(E_R1),.x_R2(E_R2),.x_R3(E_R3),.x_R4(O_R0),.x_R5(O_R1),.x_R6(O_R2),.x_R7(O_R3),
 .x_j0(E_j0),.x_j1(E_j1),.x_j2(E_j2),.x_j3(E_j3),.x_j4(O_j0),.x_j5(O_j1),.x_j6(O_j2),.x_j7(O_j3),
 .y_R0(E_R0_reg),.y_R1(E_R1_reg),.y_R2(E_R2_reg),.y_R3(E_R3_reg),.y_R4(O_R0_reg),.y_R5(O_R1_reg),.y_R6(O_R2_reg),.y_R7(O_R3_reg),
 .y_j0(E_j0_reg),.y_j1(E_j1_reg),.y_j2(E_j2_reg),.y_j3(E_j3_reg),.y_j4(O_j0_reg),.y_j5(O_j1_reg),.y_j6(O_j2_reg),.y_j7(O_j3_reg)
);
*/
butterfly8 BUT8(
	.clk(clk),      // Clock
	.rst_n(rst_n), // Asynchronous reset active low
	.b8_x_R0(E_R0),.b8_x_R1(E_R1),.b8_x_R2(E_R2),.b8_x_R3(E_R3),.b8_x_R4(O_R0),.b8_x_R5(O_R1),.b8_x_R6(O_R2),.b8_x_R7(O_R3),	      // Real part of  x   (Q7.5)
	.b8_x_j0(E_j0),.b8_x_j1(E_j1),.b8_x_j2(E_j2),.b8_x_j3(E_j3),.b8_x_j4(O_j0),.b8_x_j5(O_j1),.b8_x_j6(O_j2),.b8_x_j7(O_j3),	      // IMG part of   x   (Q7.5)
	.b8_y_R0(X_R0_reg),.b8_y_R1(X_R1_reg),.b8_y_R2(X_R2_reg),.b8_y_R3(X_R3_reg),.b8_y_R4(X_R4_reg),.b8_y_R5(X_R5_reg),.b8_y_R6(X_R6_reg),.b8_y_R7(X_R7_reg),	      // Real part of  y   (Q8.4) (+)
	.b8_y_j0(X_j0_reg),.b8_y_j1(X_j1_reg),.b8_y_j2(X_j2_reg),.b8_y_j3(X_j3_reg),.b8_y_j4(X_j4_reg),.b8_y_j5(X_j5_reg),.b8_y_j6(X_j6_reg),.b8_y_j7(X_j7_reg)      // img part of   y   (Q8.4) (+)

);
/*
regester_module reg_3 (
 .clk(clk),    // Clock
 .rst_n(rst_n),  // Asynchronous reset active low

 .x_R0(X_R0),.x_R1(X_R1),.x_R2(X_R2),.x_R3(X_R3),.x_R4(X_R4),.x_R5(X_R5),.x_R6(X_R6),.x_R7(X_R7),
 .x_j0(X_j0),.x_j1(X_j1),.x_j2(X_j2),.x_j3(X_j3),.x_j4(X_j4),.x_j5(X_j5),.x_j6(X_j6),.x_j7(X_j7),
 .y_R0(X_R0_reg),.y_R1(X_R1_reg),.y_R2(X_R2_reg),.y_R3(X_R3_reg),.y_R4(X_R4_reg),.y_R5(X_R5_reg),.y_R6(X_R6_reg),.y_R7(X_R7_reg),
 .y_j0(X_j0_reg),.y_j1(X_j1_reg),.y_j2(X_j2_reg),.y_j3(X_j3_reg),.y_j4(X_j4_reg),.y_j5(X_j5_reg),.y_j6(X_j6_reg),.y_j7(X_j7_reg)
);*/
endmodule 