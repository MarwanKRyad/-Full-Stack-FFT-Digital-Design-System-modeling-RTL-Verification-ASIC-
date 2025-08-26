module FFT_tb ();
/*I included the two tests here you can comment one and test the other , it's not the best way but I did due to a compression purposes */
logic rst_n,clk;
logic signed [11:0] x_R0_tb,x_R1_tb,x_R2_tb,x_R3_tb,x_R4_tb,x_R5_tb,x_R6_tb,x_R7_tb;
logic signed [11:0] x_j0_tb,x_j1_tb,x_j2_tb,x_j3_tb,x_j4_tb,x_j5_tb,x_j6_tb,x_j7_tb;

logic signed [11:0] X_R0_reg_tb,X_R1_reg_tb,X_R2_reg_tb,X_R3_reg_tb,X_R4_reg_tb,X_R5_reg_tb,X_R6_reg_tb,X_R7_reg_tb;
logic signed [11:0] X_j0_reg_tb,X_j1_reg_tb,X_j2_reg_tb,X_j3_reg_tb,X_j4_reg_tb,X_j5_reg_tb,X_j6_reg_tb,X_j7_reg_tb;

logic signed [11:0] x_R_tb[0:7];
logic signed [11:0] x_j_tb[0:7];
logic signed [11:0] X_R_tb[0:7];
logic signed [11:0] X_j_tb[0:7];



/*second testbench */

logic signed [11:0] X_R0_reg_tb2,X_R1_reg_tb2,X_R2_reg_tb2,X_R3_reg_tb2,X_R4_reg_tb2,X_R5_reg_tb2,X_R6_reg_tb2,X_R7_reg_tb2;
logic signed [11:0] X_j0_reg_tb2,X_j1_reg_tb2,X_j2_reg_tb2,X_j3_reg_tb2,X_j4_reg_tb2,X_j5_reg_tb2,X_j6_reg_tb2,X_j7_reg_tb2;

/*the same inputs only outputs changes */
logic signed [11:0] X_R_tb2[0:7];
logic signed [11:0] X_j_tb2[0:7];

/*for debugging*/
int correct_counter=0,error_counter=0;
int correct_counter2=0,error_counter2=0;
int base;

FFT DUT(
	.clk(clk),    // Clock
	.rst_n(rst_n),  // Asynchronous reset active low
	/*Real inputs */
	.x_R0(x_R0_tb),.x_R1(x_R1_tb),.x_R2(x_R2_tb),.x_R3(x_R3_tb),.x_R4(x_R4_tb),.x_R5(x_R5_tb),.x_R6(x_R6_tb),.x_R7(x_R7_tb),
	.x_j0(x_j0_tb),.x_j1(x_j1_tb),.x_j2(x_j2_tb),.x_j3(x_j3_tb),.x_j4(x_j4_tb),.x_j5(x_j5_tb),.x_j6(x_j6_tb),.x_j7(x_j7_tb),

	.X_R0_reg(X_R0_reg_tb),.X_R1_reg(X_R1_reg_tb),.X_R2_reg(X_R2_reg_tb),.X_R3_reg(X_R3_reg_tb),.X_R4_reg(X_R4_reg_tb),.X_R5_reg(X_R5_reg_tb),.X_R6_reg(X_R6_reg_tb),.X_R7_reg(X_R7_reg_tb),
	.X_j0_reg(X_j0_reg_tb),.X_j1_reg(X_j1_reg_tb),.X_j2_reg(X_j2_reg_tb),.X_j3_reg(X_j3_reg_tb),.X_j4_reg(X_j4_reg_tb),.X_j5_reg(X_j5_reg_tb),.X_j6_reg(X_j6_reg_tb),.X_j7_reg(X_j7_reg_tb)

);


FFT_shift DUT2(
	.clk(clk),    // Clock
	.rst_n(rst_n),  // Asynchronous reset active low
	/*Real inputs */
	.x_R0(x_R0_tb),.x_R1(x_R1_tb),.x_R2(x_R2_tb),.x_R3(x_R3_tb),.x_R4(x_R4_tb),.x_R5(x_R5_tb),.x_R6(x_R6_tb),.x_R7(x_R7_tb),
	.x_j0(x_j0_tb),.x_j1(x_j1_tb),.x_j2(x_j2_tb),.x_j3(x_j3_tb),.x_j4(x_j4_tb),.x_j5(x_j5_tb),.x_j6(x_j6_tb),.x_j7(x_j7_tb),

	.X_R0_reg(X_R0_reg_tb2),.X_R1_reg(X_R1_reg_tb2),.X_R2_reg(X_R2_reg_tb2),.X_R3_reg(X_R3_reg_tb2),.X_R4_reg(X_R4_reg_tb2),.X_R5_reg(X_R5_reg_tb2),.X_R6_reg(X_R6_reg_tb2),.X_R7_reg(X_R7_reg_tb2),
	.X_j0_reg(X_j0_reg_tb2),.X_j1_reg(X_j1_reg_tb2),.X_j2_reg(X_j2_reg_tb2),.X_j3_reg(X_j3_reg_tb2),.X_j4_reg(X_j4_reg_tb2),.X_j5_reg(X_j5_reg_tb2),.X_j6_reg(X_j6_reg_tb2),.X_j7_reg(X_j7_reg_tb2)

);
  
assign  x_R0_tb=x_R_tb[0]; 
assign  x_R1_tb=x_R_tb[1]; 
assign  x_R2_tb=x_R_tb[2]; 
assign  x_R3_tb=x_R_tb[3]; 
assign  x_R4_tb=x_R_tb[4]; 
assign  x_R5_tb=x_R_tb[5]; 
assign  x_R6_tb=x_R_tb[6]; 
assign  x_R7_tb=x_R_tb[7]; 

assign  x_j0_tb=x_j_tb[0]; 
assign  x_j1_tb=x_j_tb[1]; 
assign  x_j2_tb=x_j_tb[2]; 
assign  x_j3_tb=x_j_tb[3]; 
assign  x_j4_tb=x_j_tb[4]; 
assign  x_j5_tb=x_j_tb[5]; 
assign  x_j6_tb=x_j_tb[6]; 
assign  x_j7_tb=x_j_tb[7]; 


/*..........................................*/


assign  X_R_tb[0]=X_R0_reg_tb; 
assign  X_R_tb[1]=X_R1_reg_tb; 
assign  X_R_tb[2]=X_R2_reg_tb; 
assign  X_R_tb[3]=X_R3_reg_tb; 
assign  X_R_tb[4]=X_R4_reg_tb; 
assign  X_R_tb[5]=X_R5_reg_tb; 
assign  X_R_tb[6]=X_R6_reg_tb; 
assign  X_R_tb[7]=X_R7_reg_tb; 


assign  X_j_tb[0]=X_j0_reg_tb; 
assign  X_j_tb[1]=X_j1_reg_tb; 
assign  X_j_tb[2]=X_j2_reg_tb; 
assign  X_j_tb[3]=X_j3_reg_tb; 
assign  X_j_tb[4]=X_j4_reg_tb; 
assign  X_j_tb[5]=X_j5_reg_tb; 
assign  X_j_tb[6]=X_j6_reg_tb; 
assign  X_j_tb[7]=X_j7_reg_tb;

/*..........................................*/
assign  X_R_tb2[0]=X_R0_reg_tb2; 
assign  X_R_tb2[1]=X_R1_reg_tb2; 
assign  X_R_tb2[2]=X_R2_reg_tb2; 
assign  X_R_tb2[3]=X_R3_reg_tb2; 
assign  X_R_tb2[4]=X_R4_reg_tb2; 
assign  X_R_tb2[5]=X_R5_reg_tb2; 
assign  X_R_tb2[6]=X_R6_reg_tb2; 
assign  X_R_tb2[7]=X_R7_reg_tb2; 

assign  X_j_tb2[0]=X_j0_reg_tb2; 
assign  X_j_tb2[1]=X_j1_reg_tb2; 
assign  X_j_tb2[2]=X_j2_reg_tb2; 
assign  X_j_tb2[3]=X_j3_reg_tb2; 
assign  X_j_tb2[4]=X_j4_reg_tb2; 
assign  X_j_tb2[5]=X_j5_reg_tb2; 
assign  X_j_tb2[6]=X_j6_reg_tb2; 
assign  X_j_tb2[7]=X_j7_reg_tb2;

logic signed [11:0] design_input [0:1599];  
logic signed [11:0] design_output [0:1599];  


initial
begin
	clk=0;
	forever
	begin
		#10;
		clk=~clk;
	end
end
/*test case number 1 (basic design)*/

initial 
begin 
	$readmemb("input_data.txt", design_input);
	$readmemb("output_data.txt", design_output);
	rst_n=0;
	@(negedge clk);
	rst_n=1;
	for(int i=1 ;i <101 ;i++)
	begin
		base = 16*(i-1);   // start of block i

		for(int j=0 ;j <8 ;j++)
		begin
			x_R_tb[j]=design_input[base + (2*j)];
			x_j_tb[j]=design_input[base + (2*j) + 1];
		end
		
		repeat(3) @(negedge clk);
		
		for(int f=0 ;f <8 ;f++)
		begin
			if(X_R_tb[f]-design_output[base + (2*f)]<4 && X_R_tb[f]-design_output[base + (2*f)]>-4) //ERROR=0.25
				correct_counter++;
			else 
				error_counter++;
			if(X_j_tb[f]-design_output[base + (2*f) + 1]<4 && X_j_tb[f]-design_output[base + (2*f) + 1]>-4) //ERROR=0.25
				correct_counter++;
			else 
				error_counter++;
		end
		
	end
	$display("num of errors = %d while num of correct=%d",error_counter,correct_counter);
	$stop;
end

/*test case number 2 (enhanced design)*/
/*

initial 
begin 
	$readmemb("input_data.txt", design_input);
	$readmemb("output_data.txt", design_output);
	rst_n=0;
	@(negedge clk);
	rst_n=1;
	for(int i=1 ;i <101 ;i++)
	begin
		base = 16*(i-1);   // start of block i

		for(int j=0 ;j <8 ;j++)
		begin
			x_R_tb[j]=design_input[base + (2*j)];
			x_j_tb[j]=design_input[base + (2*j) + 1];
		end
		
		
		repeat(3) @(negedge clk);
		
		for(int f=0 ;f <8 ;f++)
		begin
			if(X_R_tb2[f]-design_output[base + (2*f)]<6 && X_R_tb2[f]-design_output[base + (2*f)]>-6) //ERROR=0.375
				correct_counter2++;
			else 
				error_counter2++;
			if(X_j_tb2[f]-design_output[base + (2*f) + 1]<6 && X_j_tb2[f]-design_output[base + (2*f) + 1]>-6) //ERROR=0.375
				correct_counter2++;
			else 
				error_counter2++;
		end
		
	end

	$display("num of errors2 = %d while num of correct2=%d",error_counter2,correct_counter2);
	$stop;
end



/*test vector*/
/*	
x_R_tb[0]=12'b00001_0000000;
x_j_tb[0]=12'b00000_0000000;
x_R_tb[4]=12'b00010_0000000;
x_j_tb[4]=12'b00000_0000000;

x_R_tb[2]=12'b00011_0000000;
x_j_tb[2]=12'b00000_0000000;
x_R_tb[6]=12'b00100_0000000;
x_j_tb[6]=12'b00000_0000000;

x_R_tb[1]=12'b01001_0000000; //9
x_j_tb[1]=12'b00000_0000000; //0
x_R_tb[5]=12'b11111_0000000; //-1
x_j_tb[5]=12'b00000_0000000; //0

x_R_tb[3]=12'b00101_0000000; //5
x_j_tb[3]=12'b00000_0000000; //0
x_R_tb[7]=12'b00110_0000000; //6
x_j_tb[7]=12'b00000_0000000; //0
*/

endmodule 