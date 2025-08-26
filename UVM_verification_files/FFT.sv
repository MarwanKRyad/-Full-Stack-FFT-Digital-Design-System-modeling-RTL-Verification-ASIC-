package FFT_golden_pkg;
import butterfly2_pkg::*;
import butterfly4_pkg::*;
import butterfly8_pkg::*;
task automatic FFT_task(
	input  signed [11:0] x_R[0:7],	  // Real part of  x (Q5.7)
	input  signed [11:0] x_j[0:7],	  // IMG part of   x  (Q5.7)
	output signed [11:0] X_R[0:7],	  // Real part of  X  (Q8.4)
	output signed [11:0] X_j[0:7]	  // IMG part of   X  (Q8.4)
);

logic signed [11:0] EE_R [0:1]; 
logic signed [11:0] EE_j [0:1];	 

logic signed [11:0] EO_R [0:1]; 
logic signed [11:0] EO_j [0:1];

logic signed [11:0] OE_R [0:1]; 
logic signed [11:0] OE_j [0:1];

logic signed [11:0] OO_R [0:1]; 
logic signed [11:0] OO_j [0:1];

logic signed [11:0] E_R [0:3]; 
logic signed [11:0] E_j [0:3];

logic signed [11:0] O_R [0:3]; 
logic signed [11:0] O_j [0:3];

/*twiddle factors*/
localparam signed [11:0] W0_8_R = 12'b00_1000000000;  // Q2.10   1
localparam signed [11:0] W0_8_j = 12'b00_0000000000;  // Q2.10   0


localparam signed [11:0] W1_8_R = 12'b0_10110101000;  // Q1.11   0.7071
localparam signed [11:0] W1_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
								  

localparam signed [11:0] W2_8_R = 12'b0_00000000000;  // Q1.11   0
localparam signed [11:0] W2_8_j = 12'b1_00000000000;  // Q1.11   -1j


localparam signed [11:0] W3_8_R = 12'b1_01001011000;  // Q1.11 	-0.7071
localparam signed [11:0] W3_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
begin

butterfly2_task (
	.b2_x_R({x_R[0],x_R[4]}),	     	  // Real part of  x   (Q5.7)
	.b2_x_j({x_j[0],x_j[4]}),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R(EE_R),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j(EE_j)	  			  		  // img part of   y   (Q6.6) (+)	
);


butterfly2_task (
	.b2_x_R({x_R[2],x_R[6]}),	      	  // Real part of  x   (Q5.7)
	.b2_x_j({x_j[2],x_j[6]}),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R(EO_R),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j(EO_j)	  			  		  // img part of   y   (Q6.6) (+)	
);

butterfly2_task (
	.b2_x_R({x_R[1],x_R[5]}),	      	  // Real part of  x   (Q5.7)
	.b2_x_j({x_j[1],x_j[5]}),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R(OE_R),	  		              // Real part of  y   (Q6.6) (+)
	.b2_y_j(OE_j)	  			          // img part of   y   (Q6.6) (+)	
);

butterfly2_task (  				  	
	.b2_x_R({x_R[3],x_R[7]}),	    	  // Real part of  x   (Q5.7)
	.b2_x_j({x_j[3],x_j[7]}),	      	  // IMG part of   x   (Q5.7)
	.b2_y_R(OO_R),	  		      		  // Real part of  y   (Q6.6) (+)
	.b2_y_j(OO_j)	  			  		  // img part of   y   (Q6.6) (+)	
);



butterfly4_task (	
	.b4_x_R({EE_R[0],EE_R[1],EO_R[0],EO_R[1]}),	      		  // Real part of  x   (Q5.7)
	.b4_x_j({EE_j[0],EE_j[1],EO_j[0],EO_j[1]}),	      		  // IMG part of   x   (Q5.7)
	.b4_y_R(E_R),	     				  // Real part of  y   (Q6.6) (+)
	.b4_y_j(E_j)	    					  // img part of   y   (Q6.6) (+)

);


butterfly4_task (	
	.b4_x_R({OE_R[0],OE_R[1],OO_R[0],OO_R[1]}),	      		  // Real part of  x   (Q5.7)
	.b4_x_j({OE_j[0],OE_j[1],OO_j[0],OO_j[1]}),	      		  // IMG part of   x   (Q5.7)
	.b4_y_R(O_R),	     				  // Real part of  y   (Q6.6) (+)
	.b4_y_j(O_j)	    					  // img part of   y   (Q6.6) (+)

);



butterfly8_task  (
	.b8_x_R({E_R[0],E_R[1],E_R[2],E_R[3],O_R[0],O_R[1],O_R[2],O_R[3]}),		      // Real part of  x   (Q7.5)
	.b8_x_j({E_j[0],E_j[1],E_j[2],E_j[3],O_j[0],O_j[1],O_j[2],O_j[3]}),		      // IMG part of   x   (Q7.5)
	.b8_y_R(X_R),	      // Real part of  y   (Q8.4) (+)
	.b8_y_j(X_j)	      // img part of   y   (Q8.4) (+)

);

end
endtask 
endpackage 