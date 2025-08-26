package coverage_pkg;
import uvm_pkg::*;
import seq_item_pkg::*;

`include "uvm_macros.svh";
	class coverage extends  uvm_component;
		`uvm_component_utils(coverage);
		uvm_analysis_export #(seq_item) coverage_export;
		uvm_tlm_analysis_fifo #(seq_item) coverage_fifo;
		seq_item cov_seq_item;

	covergroup cg;

	rst_n_transition:coverpoint cov_seq_item.rst_n 
	{
		bins zero_1=(0 => 1);
		bins one_0= (1 =>0 );
	}

	R0_max_0_min :coverpoint cov_seq_item.x_R0 
	{
		bins R0_0={0} ;
		bins R0_max={12'sd1024};  //16
		bins R0_min={-12'sd1024} ; //-16
		
	}
	R0_max_1_min :coverpoint cov_seq_item.x_R1 
	{
		bins R1_0={0} ;
		bins R1_max={12'sd1024};  //16
		bins R1_min={-12'sd1024} ; //-16
		
	}
	R0_max_2_min :coverpoint cov_seq_item.x_R2 
	{
		bins R2_0={0} ;
		bins R2_max={12'sd1024};  //16
		bins R2_min={-12'sd1024} ; //-16
		
	}
	R0_max_3_min :coverpoint cov_seq_item.x_R3
	{
		bins R3_0={0} ;
		bins R3_max={12'sd1024};  //16
		bins R3_min={-12'sd1024} ; //-16
		
	}
	R0_max_4_min :coverpoint cov_seq_item.x_R4
	{
		bins R4_0={0} ;
		bins R4_max={12'sd1024};  //16
		bins R4_min={-12'sd1024} ; //-16
		
	}
	R0_max_5_min :coverpoint cov_seq_item.x_R5 
	{
		bins R5_0={0} ;
		bins R5_max={12'sd1024};  //16
		bins R5_min={-12'sd1024} ; //-16
		
	}
	R0_max_6_min :coverpoint cov_seq_item.x_R6
	{
		bins R6_0={0} ;
		bins R6_max={12'sd1024};  //16
		bins R6_min={-12'sd1024} ; //-16
		
	}
	R0_max_7_min :coverpoint cov_seq_item.x_R7 
	{
		bins R7_0={0} ;
		bins R7_max={12'sd1024};  //16
		bins R7_min={-12'sd1024} ; //-16
		
	}



	j0_max_0_min :coverpoint cov_seq_item.x_j0 
	{
		bins j0_0={0} ;
		bins jo_max={12'sd1024};  //16
		bins j0_min={-12'sd1024} ; //-16
		
	}
	j1_max_0_min :coverpoint cov_seq_item.x_j1 
	{
		bins j1_0={0} ;
		bins j1_max={12'sd1024};  //16
		bins j1_min={-12'sd1024} ; //-16
		
	}
	j2_max_0_min :coverpoint cov_seq_item.x_j2 
	{
		bins j2_0={0} ;
		bins j2_max={12'sd1024};  //16
		bins j2_min={-12'sd1024} ; //-16
		
	}
	j3_max_0_min :coverpoint cov_seq_item.x_j3
	{
		bins j3_0={0} ;
		bins j3_max={12'sd1024};  //16
		bins j3_min={-12'sd1024} ; //-16
		
	}
	j4_max_0_min :coverpoint cov_seq_item.x_j4 
	{
		bins j4_0={0} ;
		bins j4_max={12'sd1024};  //16
		bins j4_min={-12'sd1024} ; //-16
		
	}
    j5_max_0_min :coverpoint cov_seq_item.x_j5 
	{
		bins j5_0={0} ;
		bins j5_max={12'sd1024};  //16
		bins j5_min={-12'sd1024} ; //-16
		
	}
	j6_max_0_min :coverpoint cov_seq_item.x_j6 
	{
		bins j6_0={0} ;
		bins j6_max={12'sd1024};  //16
		bins j6_min={-12'sd1024} ; //-16
		
	}
	j7_max_0_min :coverpoint cov_seq_item.x_j7
	{
		bins j7_0={0} ;
		bins j7_max={12'sd1024};  //16
		bins j7_min={-12'sd1024} ; //-16
	}	

	endgroup  
		
	function new (string name="coverage",uvm_component parent=null );
		super.new(name,parent);
		cg=new();
	endfunction 
		
	function void build_phase(uvm_phase phase );
		super.build_phase(phase);
		coverage_export=new("coverage_export",this);
		coverage_fifo=new("coverage_fifo",this);
	endfunction 


	function void connect_phase(uvm_phase phase);
			super.connect_phase(phase);
			coverage_export.connect(coverage_fifo.analysis_export);
		endfunction 

	task run_phase(uvm_phase phase );
			super.run_phase(phase);
			cov_seq_item=seq_item::type_id::create("cov_seq_item");
			forever begin
			coverage_fifo.get(cov_seq_item);
			cg.sample();
			end
		endtask

	endclass 
endpackage 