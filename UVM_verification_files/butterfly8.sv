package butterfly8_pkg;
task automatic butterfly8_task(
	input  signed  [11:0] b8_x_R   [0:7],	      // Real part of  x   (Q7.5)
	input  signed  [11:0] b8_x_j   [0:7],	      // IMG part of   x   (Q7.5)
	output signed  [11:0] b8_y_R   [0:7],	      // Real part of  y   (Q8.4) (+)
	output signed  [11:0] b8_y_j   [0:7]	      // img part of   y   (Q8.4) (+)

);

logic signed [12:0] temp_add_R1,temp_add_j1,temp_add_R2,temp_add_j2,temp_add_R3,temp_add_j3,temp_add_R4,temp_add_j4;
logic signed [12:0] temp_sub_R1,temp_sub_j1,temp_sub_R2,temp_sub_j2,temp_sub_R3,temp_sub_j3,temp_sub_R4,temp_sub_j4;
logic signed [23:0] mult_2_8_R,mult_2_8_j,mult_4_8_R,mult_4_8_j; //Q7.5
logic signed [11:0] mult_3_8_R,mult_3_8_j;

localparam signed [11:0] W1_8_R = 12'b0_10110101000;  // Q1.11   0.7071
localparam signed [11:0] W1_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j
								  

localparam signed [11:0] W2_8_R = 12'b0_00000000000;  // Q1.11   0
localparam signed [11:0] W2_8_j = 12'b1_00000000000;  // Q1.11   -1j


localparam signed [11:0] W3_8_R = 12'b1_01001011000;  // Q1.11 	-0.7071
localparam signed [11:0] W3_8_j = 12'b1_01001011000;  // Q1.11 	-0.7071j

begin
mult_2_8_R = (b8_x_R[5]) *(W1_8_R) -(b8_x_j[5]) * (W1_8_j);
mult_2_8_j=(b8_x_R[5])*(W1_8_j)+(b8_x_j[5])*(W1_8_R);

mult_3_8_R=b8_x_j[6];
mult_3_8_j=-1*b8_x_R[6];

mult_4_8_R=(b8_x_R[7]*W3_8_R)-(b8_x_j[7]*W3_8_j);
mult_4_8_j=(b8_x_R[7]*W3_8_j)+(b8_x_j[7]*W3_8_R);



temp_add_R1={b8_x_R[0][11],b8_x_R[0]} + {b8_x_R[4][11],b8_x_R[4]};
temp_add_j1={b8_x_j[0][11],b8_x_j[0]} + {b8_x_j[4][11],b8_x_j[4]};

temp_add_R2={b8_x_R[1][11],b8_x_R[1]} + {mult_2_8_R[22],mult_2_8_R[22:11]}; //ignore 12 bits 11(fraction)
temp_add_j2={b8_x_j[1][11],b8_x_j[1]} + {mult_2_8_j[22],mult_2_8_j[22:11]};

temp_add_R3={b8_x_R[2][11],b8_x_R[2]} + {mult_3_8_R[11],mult_3_8_R}; 
temp_add_j3={b8_x_j[2][11],b8_x_j[2]} + {mult_3_8_j[11],mult_3_8_j};

temp_add_R4={b8_x_R[3][11],b8_x_R[3]} + {mult_4_8_R[22],mult_4_8_R[22:11]}; //ignore 12 bits 11(fraction)
temp_add_j4={b8_x_j[3][11],b8_x_j[3]} + {mult_4_8_j[22],mult_4_8_j[22:11]};

temp_sub_R1={b8_x_R[0][11],b8_x_R[0]} - {b8_x_R[4][11],b8_x_R[4]};
temp_sub_j1={b8_x_j[0][11],b8_x_j[0]} - {b8_x_j[4][11],b8_x_j[4]};

temp_sub_R2={b8_x_R[1][11],b8_x_R[1]} - {mult_2_8_R[22],mult_2_8_R[22:11]}; //ignore 12 bits 11(fraction)
temp_sub_j2={b8_x_j[1][11],b8_x_j[1]} - {mult_2_8_j[22],mult_2_8_j[22:11]};

temp_sub_R3={b8_x_R[2][11],b8_x_R[2]} - {mult_3_8_R[11],mult_3_8_R}; 
temp_sub_j3={b8_x_j[2][11],b8_x_j[2]} - {mult_3_8_j[11],mult_3_8_j};

temp_sub_R4={b8_x_R[3][11],b8_x_R[3]} - {mult_4_8_R[22],mult_4_8_R[22:11]}; //ignore 12 bits 11(fraction)
temp_sub_j4={b8_x_j[3][11],b8_x_j[3]} - {mult_4_8_j[22],mult_4_8_j[22:11]};


b8_y_R[0]=temp_add_R1[12:1]; 				//ignore one bit fraction 
b8_y_j[0]=temp_add_j1[12:1]; 				 

b8_y_R[1]=temp_add_R2[12:1]; 				//ignore one bit fraction 
b8_y_j[1]=temp_add_j2[12:1]; 


b8_y_R[2]=temp_add_R3[12:1]; 				//ignore one bit fraction 
b8_y_j[2]=temp_add_j3[12:1]; 				 

b8_y_R[3]=temp_add_R4[12:1]; 				//ignore one bit fraction 
b8_y_j[3]=temp_add_j4[12:1]; 




b8_y_R[4]=temp_sub_R1[12:1]; 				//ignore one bit fraction 
b8_y_j[4]=temp_sub_j1[12:1]; 

b8_y_R[5]=temp_sub_R2[12:1]; 		    	//ignore one bit fraction 
b8_y_j[5]=temp_sub_j2[12:1]; 	

b8_y_R[6]=temp_sub_R3[12:1]; 		    	//ignore one bit fraction 
b8_y_j[6]=temp_sub_j3[12:1]; 

b8_y_R[7]=temp_sub_R4[12:1]; 		    	//ignore one bit fraction 
b8_y_j[7]=temp_sub_j4[12:1]; 

end
endtask 
endpackage