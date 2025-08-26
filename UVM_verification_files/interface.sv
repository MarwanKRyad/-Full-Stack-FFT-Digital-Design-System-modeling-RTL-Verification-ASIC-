interface the_interface (clk);

input clk;
logic rst_n;
logic  [11:0] x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,x_j0,x_j1,x_j2,x_j3,x_j4,x_j5,x_j6,x_j7;
logic  [11:0] X_R0_reg,X_R1_reg,X_R2_reg,X_R3_reg,X_R4_reg,X_R5_reg,X_R6_reg,X_R7_reg,X_j0_reg,X_j1_reg,X_j2_reg,X_j3_reg,X_j4_reg,X_j5_reg,X_j6_reg,X_j7_reg;


modport DUT (input clk , rst_n,x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,x_j0,x_j1,x_j2,x_j3,x_j4,x_j5,x_j6,x_j7,	
             output X_R0_reg,X_R1_reg,X_R2_reg,X_R3_reg,X_R4_reg,X_R5_reg,X_R6_reg,X_R7_reg,X_j0_reg,X_j1_reg,
             		X_j2_reg,X_j3_reg,X_j4_reg,X_j5_reg,X_j6_reg,X_j7_reg );

endinterface 



