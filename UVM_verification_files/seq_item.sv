package seq_item_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh";

class seq_item extends  uvm_sequence_item;
		`uvm_object_utils(seq_item);
		 rand logic signed  [11:0] x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,x_j0,x_j1,x_j2,x_j3,x_j4,x_j5,x_j6,x_j7; //inputs
		 rand logic  			   rst_n;
		      logic signed[11:0]   X_R0_reg,X_R1_reg,X_R2_reg,X_R3_reg,X_R4_reg,X_R5_reg,		//outputs
		 			   			   X_R6_reg,X_R7_reg,X_j0_reg,X_j1_reg,X_j2_reg,X_j3_reg,
		 			  			   X_j4_reg,X_j5_reg,X_j6_reg,X_j7_reg;

	function new (string name="seq_item");
			super.new(name);
		endfunction 

	function string covert2string();
		return $sformatf("%s rst_n=0b%0b , x_R0=0b%0b , x_R1=0b%0b , x_R2=0b%0b ,x_R3=0b%0b , x_R4=0b%0b , x_R5=0b%0b, 
							 x_R6=0b%0b,x_R7=0b%0b,x_j0=0b%0b,x_j1=0b%0b,x_j2=0b%0b,x_j3=0b%0b,x_j4=0b%0b,x_j5=0b%0b,
							 x_j6=0b%0b,x_j7=0b%0b,
							 X_R0_reg=0b%0b,X_R1_reg=0b%0b,X_R2_reg=0b%0b,X_R3_reg=0b%0b,X_R4_reg=0b%0b,X_R5_reg=0b%0b,X_R6_reg=0b%0b,
							 X_R7_reg=0b%0b,X_j0_reg=0b%0b,X_j1_reg=0b%0b,X_j2_reg=0b%0b,X_j3_reg=0b%0b,X_j4_reg=0b%0b,X_j5_reg=0b%0b,
							 X_j6_reg=0b%0b,X_j7_reg=0b%0b",super.convert2string(),rst_n,x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,x_j0,x_j1,
							 x_j2,x_j3,x_j4,x_j5,x_j6,x_j7,X_R0_reg,X_R1_reg,X_R2_reg,X_R3_reg,X_R4_reg,X_R5_reg,
							 X_R6_reg,X_R7_reg,X_j0_reg,X_j1_reg,X_j2_reg,X_j3_reg,X_j4_reg,X_j5_reg,X_j6_reg,X_j7_reg);
		 						   
	endfunction 

	function string covert2string_stimuluts();
		return $sformatf("%s rst_n=0b%0b , x_R0=0b%0b , x_R1=0b%0b , x_R2=0b%0b ,x_R3=0b%0b , x_R4=0b%0b , x_R5=0b%0b, 
							 x_R6=0b%0b,x_R7=0b%0b,x_j0=0b%0b,x_j1=0b%0b,x_j2=0b%0b,x_j3=0b%0b,x_j4=0b%0b,x_j5=0b%0b,
							 x_j6=0b%0b,x_j7=0b%0b",super.convert2string(),rst_n,x_R0,x_R1,x_R2,x_R3,x_R4,x_R5,x_R6,x_R7,x_j0,x_j1,
							 x_j2,x_j3,x_j4,x_j5,x_j6,x_j7);
	endfunction 


	/*............................................................  constraints ......................................................................*/
	constraint reset_const {rst_n dist {1:/98 , 0:/2};}

	  constraint q6_6_range {
    	x_R0  inside {[-12'sd1024 : 12'sd1024]}; // -16 -> 16 
    	x_R1  inside {[-12'sd1024 : 12'sd1024]};
    	x_R2  inside {[-12'sd1024 : 12'sd1024]};
    	x_R3  inside {[-12'sd1024 : 12'sd1024]};
    	x_R4  inside {[-12'sd1024 : 12'sd1024]};
        x_R5  inside {[-12'sd1024 : 12'sd1024]};
    	x_R6  inside {[-12'sd1024 : 12'sd1024]};
    	x_R7  inside {[-12'sd1024 : 12'sd1024]};

	    x_j0  inside {[-12'sd1024 : 12'sd1024]};
    	x_j1  inside {[-12'sd1024 : 12'sd1024]};
    	x_j2  inside {[-12'sd1024 : 12'sd1024]};
    	x_j3  inside {[-12'sd1024 : 12'sd1024]};
    	x_j4  inside {[-12'sd1024 : 12'sd1024]};
    	x_j5  inside {[-12'sd1024 : 12'sd1024]};
    	x_j6  inside {[-12'sd1024 : 12'sd1024]};
    	x_j7  inside {[-12'sd1024 : 12'sd1024]};

  }
	
	
	endclass 
endpackage 