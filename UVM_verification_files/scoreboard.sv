package scoreboard_pkg;
import uvm_pkg::*;
import FFT_golden_pkg::*;

`include "uvm_macros.svh";
import seq_item_pkg::*;
	class scoreboard extends  uvm_scoreboard;
		`uvm_component_utils(scoreboard);
		uvm_analysis_export #(seq_item) scoreboard_export;
		uvm_tlm_analysis_fifo #(seq_item) scoreboard_fifo;
		seq_item score_seq_item;
		int counter_pass=0;
		int correct_count,error_count;
		logic signed [11:0] x_R_tb[0:7];	  // Real part of  x (Q5.7)
		logic signed [11:0] x_j_tb[0:7];	  // IMG part of   x  (Q5.7)
		logic signed [11:0] X_R_tb[0:7];	  // Real part of  X  (Q8.4)
		logic signed [11:0] X_j_tb[0:7];      // IMG part of   X  (Q8.4)
		
		logic signed [11:0] X_R0_reg_tb,X_R1_reg_tb,X_R2_reg_tb,X_R3_reg_tb,X_R4_reg_tb,X_R5_reg_tb,X_R6_reg_tb,X_R7_reg_tb;
		logic signed [11:0] X_j0_reg_tb,X_j1_reg_tb,X_j2_reg_tb,X_j3_reg_tb,X_j4_reg_tb,X_j5_reg_tb,X_j6_reg_tb,X_j7_reg_tb;
		
		/* defined the queue */
		logic signed [11:0] q_R0[$]; 
		logic signed [11:0] q_R1[$]; 
		logic signed [11:0] q_R2[$]; 
		logic signed [11:0] q_R3[$]; 
		logic signed [11:0] q_R4[$]; 
		logic signed [11:0] q_R5[$]; 
		logic signed [11:0] q_R6[$]; 
		logic signed [11:0] q_R7[$]; 
		logic signed [11:0] q_j0[$]; 
		logic signed [11:0] q_j1[$]; 
		logic signed [11:0] q_j2[$]; 
		logic signed [11:0] q_j3[$]; 
		logic signed [11:0] q_j4[$]; 
		logic signed [11:0] q_j5[$]; 
		logic signed [11:0] q_j6[$]; 
		logic signed [11:0] q_j7[$]; 

		logic signed [11:0]q_R0_element;
		logic signed [11:0]q_R1_element;
		logic signed [11:0]q_R2_element;
		logic signed [11:0]q_R3_element;
		logic signed [11:0]q_R4_element;
		logic signed [11:0]q_R5_element;
		logic signed [11:0]q_R6_element;
		logic signed [11:0]q_R7_element;
		logic signed [11:0]q_j0_element;
		logic signed [11:0]q_j1_element;
		logic signed [11:0]q_j2_element;
		logic signed [11:0]q_j3_element;
		logic signed [11:0]q_j4_element;
		logic signed [11:0]q_j5_element;
		logic signed [11:0]q_j6_element;
		logic signed [11:0]q_j7_element;


	function new (string name="scoreboard",uvm_component parent=null );
		super.new(name,parent);
	endfunction 
		
	function void build_phase(uvm_phase phase );
		super.build_phase(phase);
		scoreboard_export=new("scoreboard_export",this);
		scoreboard_fifo=new("scoreboard_fifo",this);
	endfunction 

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		scoreboard_export.connect(scoreboard_fifo.analysis_export);
	endfunction 

	task run_phase(uvm_phase phase );
		super.run_phase(phase);
		score_seq_item=seq_item::type_id::create("score_seq_item");
		forever begin
			scoreboard_fifo.get(score_seq_item);
		$display("score_seq_item.X_R1_reg =%0d , rst_n=%0d",score_seq_item.X_R1_reg,score_seq_item.rst_n);
				
				if(score_seq_item.rst_n==0)
					begin 
						counter_pass=0;
						$display("size is ",q_R1.size());
						q_R0.delete();
						q_R1.delete();
						q_R2.delete();
						q_R3.delete();
						q_R4.delete();
						q_R5.delete();
						q_R6.delete();
						q_R7.delete();
						q_j0.delete();
						q_j1.delete();
						q_j2.delete();
						q_j3.delete();
						q_j4.delete();
						q_j5.delete();
						q_j6.delete();
						q_j7.delete();

						$display("size is ",q_R1.size());
					if(score_seq_item.X_R0_reg==0 && score_seq_item.X_R1_reg == 0 && score_seq_item.X_R2_reg== 0 &&score_seq_item.X_R3_reg== 0 &&score_seq_item.X_R4_reg== 0 && score_seq_item.X_R5_reg== 0 && score_seq_item.X_R6_reg== 0 && score_seq_item.X_R7_reg== 0 && score_seq_item.X_j0_reg== 0 && score_seq_item.X_j1_reg== 0 && score_seq_item.X_j2_reg== 0 && score_seq_item.X_j3_reg== 0 && score_seq_item.X_j4_reg== 0 && score_seq_item.X_j5_reg== 0 && score_seq_item.X_j6_reg== 0 && score_seq_item.X_j7_reg== 0 )
						begin
						/*do noting*/
						end
					else 
						begin
							`uvm_error("run_phase",$sformatf("error at trans %s",score_seq_item.convert2string()));
						end
					end
				else if (counter_pass<2)	
					begin
						golden_model(score_seq_item);
						counter_pass++;
					end
					
				else 
					begin
						golden_model(score_seq_item);
						q_R0_element=q_R0.pop_front();
						
						q_R1_element=q_R1.pop_front();
						$display("godlen=%0d",q_R1_element);
						
						q_R2_element=q_R2.pop_front();
						q_R3_element=q_R3.pop_front();
						q_R4_element=q_R4.pop_front();
						q_R5_element=q_R5.pop_front();
						q_R6_element=q_R6.pop_front();
						q_R7_element=q_R7.pop_front();

						q_j0_element=q_j0.pop_front();
						q_j1_element=q_j1.pop_front();
						q_j2_element=q_j2.pop_front();
						q_j3_element=q_j3.pop_front();
						q_j4_element=q_j4.pop_front();
						q_j5_element=q_j5.pop_front();
						q_j6_element=q_j6.pop_front();
						q_j7_element=q_j7.pop_front();
						
				if( ((q_R0_element - score_seq_item.X_R0_reg) > 5  ||  (q_R0_element - score_seq_item.X_R0_reg) < -5) ||
				    ((q_R1_element - score_seq_item.X_R1_reg) > 5  ||  (q_R1_element-  score_seq_item.X_R1_reg) < -5)  ||
				    ((q_R2_element - score_seq_item.X_R2_reg) > 5  ||  (q_R2_element-  score_seq_item.X_R2_reg) < -5)  ||
				    ((q_R3_element - score_seq_item.X_R3_reg) > 5  ||  (q_R3_element-  score_seq_item.X_R3_reg) < -5)  ||
				    ((q_R4_element - score_seq_item.X_R4_reg) > 5  ||  (q_R4_element-  score_seq_item.X_R4_reg) < -5)  ||
				    ((q_R5_element - score_seq_item.X_R5_reg) > 5  ||  (q_R5_element-  score_seq_item.X_R5_reg) < -5)  ||
				    ((q_R6_element - score_seq_item.X_R6_reg) > 5  ||  (q_R6_element-  score_seq_item.X_R6_reg) < -5)  ||
				    ((q_R7_element - score_seq_item.X_R7_reg) > 5  ||  (q_R7_element-  score_seq_item.X_R7_reg) < -5)  ||
				    ((q_j0_element - score_seq_item.X_j0_reg) > 5  ||  (q_j0_element - score_seq_item.X_j0_reg) < -5) ||
				    ((q_j1_element - score_seq_item.X_j1_reg) > 5  ||  (q_j1_element - score_seq_item.X_j1_reg) < -5) ||
				    ((q_j2_element - score_seq_item.X_j2_reg) > 5  ||  (q_j2_element - score_seq_item.X_j2_reg) < -5) ||
				    ((q_j3_element - score_seq_item.X_j3_reg) > 5  ||  (q_j3_element - score_seq_item.X_j3_reg) < -5) ||
				    ((q_j4_element - score_seq_item.X_j4_reg) > 5  ||  (q_j4_element - score_seq_item.X_j4_reg) < -5) ||
				    ((q_j5_element - score_seq_item.X_j5_reg) > 5  ||  (q_j5_element - score_seq_item.X_j5_reg) < -5) ||
				    ((q_j6_element - score_seq_item.X_j6_reg) > 5  ||  (q_j6_element - score_seq_item.X_j6_reg) < -5) ||
				    ((q_j7_element - score_seq_item.X_j7_reg) > 5  ||  (q_j7_element - score_seq_item.X_j7_reg) < -5) )
					begin
					
					`uvm_error("run_phase",$sformatf("error at trans %s",score_seq_item.convert2string()));
					error_count++;
				end	
			else			
					correct_count++;
				end
			end
		endtask

task  golden_model(seq_item seq_item_param); 
  x_R_tb={seq_item_param.x_R0,seq_item_param.x_R1,seq_item_param.x_R2,seq_item_param.x_R3,seq_item_param.x_R4,seq_item_param.x_R5,seq_item_param.x_R6,seq_item_param.x_R7};
  x_j_tb={seq_item_param.x_j0,seq_item_param.x_j1,seq_item_param.x_j2,seq_item_param.x_j3,seq_item_param.x_j4,seq_item_param.x_j5,seq_item_param.x_j6,seq_item_param.x_j7};
FFT_task(
			x_R_tb,	  // Real part of  x (Q5.7)
			x_j_tb,	  // IMG part of   x  (Q5.7)
			X_R_tb,	  // Real part of  X  (Q8.4)
			X_j_tb	  // IMG part of   X  (Q8.4)
		);

copy_array_to_regs();
endtask 

function void copy_array_to_regs();
    X_R0_reg_tb = X_R_tb[0];
    X_R1_reg_tb = X_R_tb[1];
    X_R2_reg_tb = X_R_tb[2];
    X_R3_reg_tb = X_R_tb[3];
    X_R4_reg_tb = X_R_tb[4];
    X_R5_reg_tb = X_R_tb[5];
    X_R6_reg_tb = X_R_tb[6];
    X_R7_reg_tb = X_R_tb[7];

    X_j0_reg_tb = X_j_tb[0];
    X_j1_reg_tb = X_j_tb[1];
    X_j2_reg_tb = X_j_tb[2];
    X_j3_reg_tb = X_j_tb[3];
    X_j4_reg_tb = X_j_tb[4];
    X_j5_reg_tb = X_j_tb[5];
    X_j6_reg_tb = X_j_tb[6];
    X_j7_reg_tb = X_j_tb[7];
    q_R0.push_back(X_R0_reg_tb);
    q_R1.push_back(X_R1_reg_tb);
    q_R2.push_back(X_R2_reg_tb);
    q_R3.push_back(X_R3_reg_tb);
    q_R4.push_back(X_R4_reg_tb);
    q_R5.push_back(X_R5_reg_tb);
    q_R6.push_back(X_R6_reg_tb);
    q_R7.push_back(X_R7_reg_tb);

    q_j0.push_back(X_j0_reg_tb);
    q_j1.push_back(X_j1_reg_tb);
    q_j2.push_back(X_j2_reg_tb);
    q_j3.push_back(X_j3_reg_tb);
    q_j4.push_back(X_j4_reg_tb);
    q_j5.push_back(X_j5_reg_tb);
    q_j6.push_back(X_j6_reg_tb);
    q_j7.push_back(X_j7_reg_tb);

endfunction

function void report_phase(uvm_phase phase );
		super.report_phase(phase);
		`uvm_info("report_phase",($sformatf("correct_count=%0d",correct_count)), UVM_MEDIUM );
		`uvm_info("report_phase",($sformatf("error_count=%0d",error_count)),UVM_MEDIUM );
	endfunction 


	endclass 
endpackage 