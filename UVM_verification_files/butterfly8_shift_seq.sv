module butterfly8_shift_seq (
	input clk,    // Clock
	input rst_n,  // synchronous reset active low
	input  signed  [11:0] b8_x_R0,b8_x_R1,b8_x_R2,b8_x_R3,b8_x_R4,b8_x_R5,b8_x_R6,b8_x_R7,	      // Real part of  x   (Q7.5)
	input  signed  [11:0] b8_x_j0,b8_x_j1,b8_x_j2,b8_x_j3,b8_x_j4,b8_x_j5,b8_x_j6,b8_x_j7,	      // IMG part of   x   (Q7.5)
	output reg signed  [11:0] b8_y_R0,b8_y_R1,b8_y_R2,b8_y_R3,b8_y_R4,b8_y_R5,b8_y_R6,b8_y_R7,	      // Real part of  y   (Q8.4) (+)
	output reg signed  [11:0] b8_y_j0,b8_y_j1,b8_y_j2,b8_y_j3,b8_y_j4,b8_y_j5,b8_y_j6,b8_y_j7      // img part of   y   (Q8.4) (+)

);


wire signed [12:0] temp_add_R1,temp_add_j1,temp_add_R2,temp_add_j2,temp_add_R3,temp_add_j3,temp_add_R4,temp_add_j4;
wire signed [12:0] temp_sub_R1,temp_sub_j1,temp_sub_R2,temp_sub_j2,temp_sub_R3,temp_sub_j3,temp_sub_R4,temp_sub_j4;
wire signed [23:0] mult_2_8_R,mult_2_8_j,mult_4_8_R,mult_4_8_j; //Q7.5
wire signed [11:0] mult_3_8_R,mult_3_8_j;
reg signed  [11:0] b8_y_R0_comb,b8_y_R1_comb,b8_y_R2_comb,b8_y_R3_comb,b8_y_R4_comb,b8_y_R5_comb,b8_y_R6_comb,b8_y_R7_comb;
reg signed  [11:0] b8_y_j0_comb,b8_y_j1_comb,b8_y_j2_comb,b8_y_j3_comb,b8_y_j4_comb,b8_y_j5_comb,b8_y_j6_comb,b8_y_j7_comb;

always @(posedge clk , negedge rst_n)
begin
	if (~rst_n) 
		begin

		end
		
	else
		begin
					
		end

end

localparam signed [11:0] W1_8_R = 12'b0_10110101000;  // Q1.11   0.7071
localparam signed [11:0] W1_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
								  

localparam signed [11:0] W2_8_R = 12'b0_00000000000;  // Q1.11   0
localparam signed [11:0] W2_8_j = 12'b1_00000000000;  // Q1.11   -1j


localparam signed [11:0] W3_8_R = 12'b1_01001011000;  // Q1.11 	-0.7071
localparam signed [11:0] W3_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j


wire signed [23:0] xR5_24 = {{12{b8_x_R5[11]}}, b8_x_R5};
wire signed [23:0] xI5_24 = {{12{b8_x_j5[11]}}, b8_x_j5};
wire signed [23:0] xR7_24 = {{12{b8_x_R7[11]}}, b8_x_R7};
wire signed [23:0] xI7_24 = {{12{b8_x_j7[11]}}, b8_x_j7};
wire signed [23:0] mult_R_R;
//assign mult_R_R=(  xR5_24 >>> 1 );
assign mult_R_R =  (  xR5_24 >>> 1 )   // x/2
                  + ( xR5_24 >>> 3 )   // x/8
                  + ( xR5_24 >>> 4 )   // x/16
                  + ( xR5_24 >>> 6 )   // x/64
                  + ( xR5_24 >>> 8 );   // x/256
 


wire signed [23:0] mult_j_R;
assign mult_j_R =  (  xI5_24 >>> 1 )   // x/2
                  + ( xI5_24 >>> 3 )   // x/8
                  + ( xI5_24 >>> 4 )   // x/16
                  + ( xI5_24 >>> 6 )   // x/64
                  + ( xI5_24 >>> 8 ) ;  // x/256



wire signed [23:0] mult_R_j;
assign mult_R_j = -(( xR5_24>>> 1 )
                  +  (xR5_24 >>> 3 )
                  +  (xR5_24 >>> 4 )
                  +  (xR5_24 >>> 6 )
                  +  (xR5_24 >>> 8 ));




wire signed [23:0] mult_j_j;
assign mult_j_j = -((  xI5_24 >>> 1 )
                  +  ( xI5_24 >>> 3 )
                  +  ( xI5_24 >>> 4 )
                  +  ( xI5_24 >>> 6 )
                  +  ( xI5_24 >>> 8 ));


///////////////////////////
wire signed [23:0] mult_R_R3;
assign mult_R_R3 =  -((  xR7_24 >>> 1 )   // x/2
                  + ( xR7_24 >>> 3 )   // x/8
                  + ( xR7_24 >>> 4 )   // x/16
                  + ( xR7_24 >>> 6 )   // x/64
                  + ( xR7_24 >>> 8 ));   // x/256



wire signed [23:0] mult_j_R3;
assign mult_j_R3 =  -((xI7_24 >>> 1 )   // x/2
                  + ( xI7_24 >>> 3 )   // x/8
                  + ( xI7_24 >>> 4 )   // x/16
                  + ( xI7_24 >>> 6 )   // x/64
                  + ( xI7_24 >>> 8 ));   // x/256


wire signed [23:0] mult_R_j3;
assign mult_R_j3 = -(( xR7_24 >>> 1 )
                  +  ( xR7_24 >>> 3 )
                  +  ( xR7_24 >>> 4 )
                  +  ( xR7_24 >>> 6 )
                  +  ( xR7_24 >>> 8 ));




wire signed [23:0] mult_j_j3;
assign mult_j_j3 = -(( xI7_24 >>> 1 )
                  +  ( xI7_24 >>> 3 )
                  +  ( xI7_24 >>> 4 )
                  +  ( xI7_24 >>> 6 )
                  +  ( xI7_24 >>> 8 ));



assign mult_2_8_R = mult_R_R -mult_j_j;
assign mult_2_8_j=  mult_R_j+mult_j_R;

assign mult_3_8_R=b8_x_j6;
assign mult_3_8_j=-1*b8_x_R6;

assign mult_4_8_R=mult_R_R3-mult_j_j3;
assign mult_4_8_j=mult_R_j3+mult_j_R3;



assign temp_add_R1={b8_x_R0[11],b8_x_R0} + {b8_x_R4[11],b8_x_R4};
assign temp_add_j1={b8_x_j0[11],b8_x_j0} + {b8_x_j4[11],b8_x_j4};

assign temp_add_R2={b8_x_R1[11],b8_x_R1} + {mult_2_8_R[11],mult_2_8_R[11:0]}; //ignore 12 bits 11(fraction)
assign temp_add_j2={b8_x_j1[11],b8_x_j1} + {mult_2_8_j[22],mult_2_8_j[11:0]};

assign temp_add_R3={b8_x_R2[11],b8_x_R2} + {mult_3_8_R[11],mult_3_8_R}; 
assign temp_add_j3={b8_x_j2[11],b8_x_j2} + {mult_3_8_j[11],mult_3_8_j};

assign temp_add_R4={b8_x_R3[11],b8_x_R3} + {mult_4_8_R[11],mult_4_8_R[11:0]}; //ignore 12 bits 11(fraction)
assign temp_add_j4={b8_x_j3[11],b8_x_j3} + {mult_4_8_j[11],mult_4_8_j[11:0]};

assign temp_sub_R1={b8_x_R0[11],b8_x_R0} - {b8_x_R4[11],b8_x_R4};
assign temp_sub_j1={b8_x_j0[11],b8_x_j0} - {b8_x_j4[11],b8_x_j4};

assign temp_sub_R2={b8_x_R1[11],b8_x_R1} - {mult_2_8_R[11],mult_2_8_R[11:0]}; //ignore 12 bits 11(fraction)
assign temp_sub_j2={b8_x_j1[11],b8_x_j1} - {mult_2_8_j[11],mult_2_8_j[11:0]};

assign temp_sub_R3={b8_x_R2[11],b8_x_R2} - {mult_3_8_R[11],mult_3_8_R}; 
assign temp_sub_j3={b8_x_j2[11],b8_x_j2} - {mult_3_8_j[11],mult_3_8_j};

assign temp_sub_R4={b8_x_R3[11],b8_x_R3} - {mult_4_8_R[11],mult_4_8_R[11:0]}; //ignore 12 bits 11(fraction)
assign temp_sub_j4={b8_x_j3[11],b8_x_j3} - {mult_4_8_j[11],mult_4_8_j[11:0]};







assign b8_y_R0_comb=temp_add_R1[12:1]; 				//ignore one bit fraction 
assign b8_y_j0_comb=temp_add_j1[12:1]; 				 
assign b8_y_R1_comb=temp_add_R2[12:1]; 				//ignore one bit fraction 
assign b8_y_j1_comb=temp_add_j2[12:1]; 
assign b8_y_R2_comb=temp_add_R3[12:1]; 				//ignore one bit fraction 
assign b8_y_j2_comb=temp_add_j3[12:1]; 				 
assign b8_y_R3_comb=temp_add_R4[12:1]; 				//ignore one bit fraction 
assign b8_y_j3_comb=temp_add_j4[12:1]; 
assign b8_y_R4_comb=temp_sub_R1[12:1]; 				//ignore one bit fraction 
assign b8_y_j4_comb=temp_sub_j1[12:1]; 
assign b8_y_R5_comb=temp_sub_R2[12:1]; 		    	//ignore one bit fraction 
assign b8_y_j5_comb=temp_sub_j2[12:1]; 	
assign b8_y_R6_comb=temp_sub_R3[12:1]; 		    	//ignore one bit fraction 
assign b8_y_j6_comb=temp_sub_j3[12:1]; 
assign b8_y_R7_comb=temp_sub_R4[12:1]; 		    	//ignore one bit fraction 
assign b8_y_j7_comb=temp_sub_j4[12:1]; 



always @(posedge clk)
begin
	if (~rst_n) 
		begin
	        b8_y_R0<=0;
            b8_y_j0<=0;
            b8_y_R1<=0;
            b8_y_j1<=0;
            b8_y_R2<=0;
            b8_y_j2<=0;
            b8_y_R3<=0;
            b8_y_j3<=0;
            b8_y_R4<=0;
            b8_y_j4<=0;
            b8_y_R5<=0;
            b8_y_j5<=0;
            b8_y_R6<=0;
            b8_y_j6<=0;
            b8_y_R7<=0;
            b8_y_j7<=0;
		end
		
	else
		begin
		    b8_y_R0<=b8_y_R0_comb;
 			b8_y_j0<=b8_y_j0_comb;
 			b8_y_R1<=b8_y_R1_comb;
 			b8_y_j1<=b8_y_j1_comb;
 			b8_y_R2<=b8_y_R2_comb;
 			b8_y_j2<=b8_y_j2_comb;
 			b8_y_R3<=b8_y_R3_comb;
 			b8_y_j3<=b8_y_j3_comb;
 			b8_y_R4<=b8_y_R4_comb;
 			b8_y_j4<=b8_y_j4_comb;
 			b8_y_R5<=b8_y_R5_comb;
 			b8_y_j5<=b8_y_j5_comb;
 			b8_y_R6<=b8_y_R6_comb;
 			b8_y_j6<=b8_y_j6_comb;
 			b8_y_R7<=b8_y_R7_comb;
 			b8_y_j7<=b8_y_j7_comb;			
		end

end	

endmodule