module butterfly2_seq (
	input clk,    // Clock
	input rst_n,  // synchronous reset active low
	input  signed  [11:0] b2_x_R0,b2_x_R1 ,	      // Real part of  x   (Q5.7)
	input  signed  [11:0] b2_x_j0,b2_x_j1 ,	      // IMG part of   x   (Q5.7)
	output reg signed  [11:0] b2_y_R0,b2_y_R1 ,	      // Real part of  y   (Q6.6) (+)
	output reg signed  [11:0] b2_y_j0,b2_y_j1 	      // img part of   y   (Q6.6) (+)


	
);


wire signed  [12:0] temp_add_R,temp_add_j;
wire signed  [12:0] temp_sub_R,temp_sub_j;
reg  signed  [11:0] b2_y_R0_comb,b2_y_R1_comb,b2_y_j0_comb,b2_y_j1_comb;
assign temp_add_R={b2_x_R0[11],b2_x_R0} + {b2_x_R1[11],b2_x_R1};
assign temp_add_j={b2_x_j0[11],b2_x_j0} + {b2_x_j1[11],b2_x_j1};

assign temp_sub_R={b2_x_R0[11],b2_x_R0} - {b2_x_R1[11],b2_x_R1};
assign temp_sub_j={b2_x_j0[11],b2_x_j0} - {b2_x_j1[11],b2_x_j1};

assign b2_y_R0_comb=temp_add_R[12:1]; 				//ignore one bit fraction 
assign b2_y_j0_comb=temp_add_j[12:1]; 				 
assign b2_y_R1_comb=temp_sub_R[12:1]; 		    //ignore one bit fraction 
assign b2_y_j1_comb=temp_sub_j[12:1]; 

always @(posedge clk)
begin
	if (~rst_n) 
		begin
		b2_y_R0<=0;
		b2_y_R1<=0;
		b2_y_j0<=0;
		b2_y_j1<=0;
		end
		
	else
		begin
		b2_y_R0<=b2_y_R0_comb;
		b2_y_R1<=b2_y_R1_comb;
		b2_y_j0<=b2_y_j0_comb;
		b2_y_j1<=b2_y_j1_comb;			
		end

end		
	


endmodule