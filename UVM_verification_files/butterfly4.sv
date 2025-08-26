package butterfly4_pkg;
task automatic butterfly4_task(
	input  signed  [11:0] b4_x_R   [0:3],	      // Real part of  x   (Q6.6)
	input  signed  [11:0] b4_x_j   [0:3],	      // IMG part of   x   (Q6.6)
	output signed  [11:0] b4_y_R   [0:3],	      // Real part of  y   (Q7.5) (+)
	output signed  [11:0] b4_y_j   [0:3]	      // img part of   y   (Q7.5) (+)

);

logic signed [12:0] temp_add_R1,temp_add_j1,temp_add_R2,temp_add_j2;
logic signed [12:0] temp_sub_R1,temp_sub_j1,temp_sub_R2,temp_sub_j2;
logic signed [11:0] mult_R,mult_j;

begin
mult_R=b4_x_j[3];
mult_j=-1*b4_x_R[3];
temp_add_R1={b4_x_R[0][11],b4_x_R[0]} + {b4_x_R[2][11],b4_x_R[2]};
temp_add_j1={b4_x_j[0][11],b4_x_j[0]} + {b4_x_j[2][11],b4_x_j[2]};

temp_add_R2={b4_x_R[1][11],b4_x_R[1]} + {mult_R[11],mult_R};
temp_add_j2={b4_x_j[1][11],b4_x_j[1]} + {mult_j[11],mult_j};

temp_sub_R1={b4_x_R[0][11],b4_x_R[0]} - {b4_x_R[2][11],b4_x_R[2]};
temp_sub_j1={b4_x_j[0][11],b4_x_j[0]} - {b4_x_j[2][11],b4_x_j[2]};

temp_sub_R2={b4_x_R[1][11],b4_x_R[1]} - {mult_R[11],mult_R};
temp_sub_j2={b4_x_j[1][11],b4_x_j[1]} - {mult_j[11],mult_j};

b4_y_R[0]=temp_add_R1[12:1]; 				//ignore one bit fraction 
b4_y_j[0]=temp_add_j1[12:1]; 				 

b4_y_R[1]=temp_add_R2[12:1]; 				//ignore one bit fraction 
b4_y_j[1]=temp_add_j2[12:1]; 

b4_y_R[2]=temp_sub_R1[12:1]; 				//ignore one bit fraction 
b4_y_j[2]=temp_sub_j1[12:1]; 

b4_y_R[3]=temp_sub_R2[12:1]; 		    	//ignore one bit fraction 
b4_y_j[3]=temp_sub_j2[12:1]; 	
end
endtask
endpackage