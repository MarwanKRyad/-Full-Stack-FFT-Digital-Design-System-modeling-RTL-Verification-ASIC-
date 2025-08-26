module FFT_shift (the_interface.DUT inter_type);

wire signed [11:0] EE_R0,EE_R1;
wire signed [11:0] EE_j0,EE_j1; 
wire signed [11:0] EO_R0,EO_R1;
wire signed [11:0] EO_j0,EO_j1;
wire signed [11:0] OE_R0,OE_R1;
wire signed [11:0] OE_j0,OE_j1;
wire signed [11:0] OO_R0,OO_R1;
wire signed [11:0] OO_j0,OO_j1;
wire signed [11:0] E_R0,E_R1,E_R2,E_R3; 
wire signed [11:0] E_j0,E_j1,E_j2,E_j3;

wire signed [11:0] O_R0,O_R1,O_R2,O_R3;
wire signed [11:0] O_j0,O_j1,O_j2,O_j3;





/*twiddle factors*/
localparam signed [11:0] W0_8_R = 12'b00_1000000000;  // Q2.10   1
localparam signed [11:0] W0_8_j = 12'b00_0000000000;  // Q2.10   0


localparam signed [11:0] W1_8_R = 12'b0_10110101000;  // Q1.11   0.7071
localparam signed [11:0] W1_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
								  

localparam signed [11:0] W2_8_R = 12'b0_00000000000;  // Q1.11   0
localparam signed [11:0] W2_8_j = 12'b1_00000000000;  // Q1.11   -1j


localparam signed [11:0] W3_8_R = 12'b1_01001011000;  // Q1.11 	-0.7071
localparam signed [11:0] W3_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j


butterfly2_seq but2_1(
	.clk(inter_type.clk),    				  		  				  // Clock
	.rst_n(inter_type.rst_n),  			  							  // Asynchronous reset active low
	.b2_x_R0(inter_type.x_R0),.b2_x_R1(inter_type.x_R4),	     	  // Real part of  x   (Q5.7)
	.b2_x_j0(inter_type.x_j0),.b2_x_j1(inter_type.x_j4),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(EE_R0),.b2_y_R1(EE_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(EE_j0),.b2_y_j1(EE_j1)	  			  		  // img part of   y   (Q6.6) (+)	
);


butterfly2_seq but2_2(
	.clk(inter_type.clk),    				  		  // Clock
	.rst_n(inter_type.rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(inter_type.x_R2),.b2_x_R1(inter_type.x_R6),	      	  // Real part of  x   (Q5.7)
	.b2_x_j0(inter_type.x_j2),.b2_x_j1(inter_type.x_j6),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(EO_R0),.b2_y_R1(EO_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(EO_j0),.b2_y_j1(EO_j1)		  			  		  // img part of   y   (Q6.6) (+)	
);

butterfly2_seq but2_3(
	.clk(inter_type.clk),    				  		  // Clock
	.rst_n(inter_type.rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(inter_type.x_R1),.b2_x_R1(inter_type.x_R5),	      	  // Real part of  x   (Q5.7)
	.b2_x_j0(inter_type.x_j1),.b2_x_j1(inter_type.x_j5),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(OE_R0),.b2_y_R1(OE_R1),  		              // Real part of  y   (Q6.6) (+)
	.b2_y_j0(OE_j0),.b2_y_j1(OE_j1)	  			          // img part of   y   (Q6.6) (+)	
);

butterfly2_seq but2_4(
	.clk(inter_type.clk),    				  		  // Clock
	.rst_n(inter_type.rst_n),  			  		  // Asynchronous reset active low
	.b2_x_R0(inter_type.x_R3),.b2_x_R1(inter_type.x_R7),	    	  // Real part of  x   (Q5.7)
	.b2_x_j0(inter_type.x_j3),.b2_x_j1(inter_type.x_j7),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R0(OO_R0),.b2_y_R1(OO_R1),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j0(OO_j0),.b2_y_j1(OO_j1)		  			  		  // img part of   y   (Q6.6) (+)	
);



butterfly4_seq but4_1(	
	.clk(inter_type.clk),    				  		  // Clock
	.rst_n(inter_type.rst_n),  			  		  // Asynchronous reset active low    					  // img part of   y   (Q6.6) (+)
    .b4_x_R0(EE_R0),.b4_x_R1(EE_R1),.b4_x_R2(EO_R0),.b4_x_R3(EO_R1),
    .b4_x_j0(EE_j0),.b4_x_j1(EE_j1),.b4_x_j2(EO_j0),.b4_x_j3(EO_j1),
    .b4_y_R0(E_R0),.b4_y_R1(E_R1),.b4_y_R2(E_R2),.b4_y_R3(E_R3),
    .b4_y_j0(E_j0),.b4_y_j1(E_j1),.b4_y_j2(E_j2),.b4_y_j3(E_j3) 
);


butterfly4_seq but4_2(	
	.clk(inter_type.clk),    				  		  // Clock
	.rst_n(inter_type.rst_n),  			  		  // Asynchronous reset active low	  
	.b4_x_R0(OE_R0),.b4_x_R1(OE_R1),.b4_x_R2(OO_R0),.b4_x_R3(OO_R1),
    .b4_x_j0(OE_j0),.b4_x_j1(OE_j1),.b4_x_j2(OO_j0),.b4_x_j3(OO_j1),
    .b4_y_R0(O_R0),.b4_y_R1(O_R1),.b4_y_R2(O_R2),.b4_y_R3(O_R3),
    .b4_y_j0(O_j0),.b4_y_j1(O_j1),.b4_y_j2(O_j2),.b4_y_j3(O_j3)  					  

);




butterfly8_shift_seq BUT8(
	.clk(inter_type.clk),      // Clock
	.rst_n(inter_type.rst_n), // Asynchronous reset active low
	.b8_x_R0(E_R0),.b8_x_R1(E_R1),.b8_x_R2(E_R2),.b8_x_R3(E_R3),.b8_x_R4(O_R0),.b8_x_R5(O_R1),.b8_x_R6(O_R2),.b8_x_R7(O_R3),	      // Real part of  x   (Q7.5)
	.b8_x_j0(E_j0),.b8_x_j1(E_j1),.b8_x_j2(E_j2),.b8_x_j3(E_j3),.b8_x_j4(O_j0),.b8_x_j5(O_j1),.b8_x_j6(O_j2),.b8_x_j7(O_j3),	      // IMG part of   x   (Q7.5)
		.b8_y_R0(inter_type.X_R0_reg),.b8_y_R1(inter_type.X_R1_reg),.b8_y_R2(inter_type.X_R2_reg),.b8_y_R3(inter_type.X_R3_reg),.b8_y_R4(inter_type.X_R4_reg),.b8_y_R5(inter_type.X_R5_reg),.b8_y_R6(inter_type.X_R6_reg),.b8_y_R7(inter_type.X_R7_reg),	      // Real part of  y   (Q8.4) (+)
	.b8_y_j0(inter_type.X_j0_reg),.b8_y_j1(inter_type.X_j1_reg),.b8_y_j2(inter_type.X_j2_reg),.b8_y_j3(inter_type.X_j3_reg),.b8_y_j4(inter_type.X_j4_reg),.b8_y_j5(inter_type.X_j5_reg),.b8_y_j6(inter_type.X_j6_reg),.b8_y_j7(inter_type.X_j7_reg)      // img part of   y   (Q8.4) (+)
);

endmodule 