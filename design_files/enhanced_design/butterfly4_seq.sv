module butterfly4_seq (
	input clk,    // Clock
	input rst_n,  // synchronous reset active low
	input  signed  [11:0] b4_x_R0,b4_x_R1,b4_x_R2,b4_x_R3,	      // Real part of  x   (Q6.6)
	input  signed  [11:0] b4_x_j0,b4_x_j1,b4_x_j2,b4_x_j3,	      // IMG part of   x   (Q6.6)
	output reg signed  [11:0] b4_y_R0,b4_y_R1,b4_y_R2,b4_y_R3,	      // Real part of  y   (Q7.5) (+)
	output reg signed  [11:0] b4_y_j0,b4_y_j1,b4_y_j2,b4_y_j3	      // img part of   y   (Q7.5) (+)

);


wire signed [12:0] temp_add_R1,temp_add_j1,temp_add_R2,temp_add_j2;
wire signed [12:0] temp_sub_R1,temp_sub_j1,temp_sub_R2,temp_sub_j2;
wire signed [11:0] mult_R,mult_j;
reg  signed  [11:0]	b4_y_R0_comb,b4_y_R1_comb,b4_y_R2_comb,b4_y_R3_comb,b4_y_j0_comb,b4_y_j1_comb,b4_y_j2_comb,b4_y_j3_comb;
assign mult_R=b4_x_j3;
assign mult_j=-1*b4_x_R3;
assign temp_add_R1={b4_x_R0[11],b4_x_R0} + {b4_x_R2[11],b4_x_R2};
assign temp_add_j1={b4_x_j0[11],b4_x_j0} + {b4_x_j2[11],b4_x_j2};

assign temp_add_R2={b4_x_R1[11],b4_x_R1} + {mult_R[11],mult_R};
assign temp_add_j2={b4_x_j1[11],b4_x_j1} + {mult_j[11],mult_j};

assign temp_sub_R1={b4_x_R0[11],b4_x_R0} - {b4_x_R2[11],b4_x_R2};
assign temp_sub_j1={b4_x_j0[11],b4_x_j0} - {b4_x_j2[11],b4_x_j2};

assign temp_sub_R2={b4_x_R1[11],b4_x_R1} - {mult_R[11],mult_R};
assign temp_sub_j2={b4_x_j1[11],b4_x_j1} - {mult_j[11],mult_j};


assign b4_y_R0_comb=temp_add_R1[12:1]; 				//ignore one bit fraction 
assign b4_y_j0_comb=temp_add_j1[12:1]; 				 
assign b4_y_R1_comb=temp_add_R2[12:1]; 				//ignore one bit fraction 
assign b4_y_j1_comb=temp_add_j2[12:1]; 
assign b4_y_R2_comb=temp_sub_R1[12:1]; 				//ignore one bit fraction 
assign b4_y_j2_comb=temp_sub_j1[12:1]; 
assign b4_y_R3_comb=temp_sub_R2[12:1]; 		    	//ignore one bit fraction 
assign b4_y_j3_comb=temp_sub_j2[12:1]; 	

always @(posedge clk)
begin
	if (~rst_n) 
		begin
	       b4_y_R0<=0;
	       b4_y_j0<=0;
	       b4_y_R1<=0;
	       b4_y_j1<=0;
	       b4_y_R2<=0;
	       b4_y_j2<=0;
	       b4_y_R3<=0;
	       b4_y_j3<=0;
		end
		
	else
		begin
			b4_y_R0<=b4_y_R0_comb;
			b4_y_j0<=b4_y_j0_comb;
			b4_y_R1<=b4_y_R1_comb;
			b4_y_j1<=b4_y_j1_comb;
			b4_y_R2<=b4_y_R2_comb;
			b4_y_j2<=b4_y_j2_comb;
			b4_y_R3<=b4_y_R3_comb;
			b4_y_j3<=b4_y_j3_comb;		
		end

end




endmodule