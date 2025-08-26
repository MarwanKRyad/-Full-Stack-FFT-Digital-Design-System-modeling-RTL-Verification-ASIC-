package monitor_pkg;
import uvm_pkg::*;
import seq_item_pkg::*;
`include "uvm_macros.svh";
	class monitor extends uvm_monitor;
		`uvm_component_utils(monitor);
		virtual the_interface mon_vif;
		seq_item mon_seq;
		uvm_analysis_port #(seq_item) mon_port;

		function new (string name="monitor",uvm_component parent=null);
			super.new(name,parent);
		endfunction

		function void build_phase(uvm_phase phase );
		super.build_phase(phase);
		mon_port=new("mon_port",this);
		mon_seq=seq_item::type_id::create("mon_seq");
		endfunction 
		
		task run_phase(uvm_phase phase );
			super.run_phase(phase);
			
			forever begin
			mon_seq=seq_item::type_id::create("mon_seq");
			@(negedge (mon_vif.clk));

			mon_seq.rst_n=mon_vif.rst_n;
			mon_seq.x_R0=mon_vif.x_R0;
			mon_seq.x_R1=mon_vif.x_R1;
			mon_seq.x_R2=mon_vif.x_R2;
			mon_seq.x_R3=mon_vif.x_R3;
			mon_seq.x_R4=mon_vif.x_R4;
			mon_seq.x_R5=mon_vif.x_R5;
			mon_seq.x_R6=mon_vif.x_R6;
			mon_seq.x_R7=mon_vif.x_R7;

			mon_seq.x_j0=mon_vif.x_j0;
			mon_seq.x_j1=mon_vif.x_j1;
			mon_seq.x_j2=mon_vif.x_j2;
			mon_seq.x_j3=mon_vif.x_j3;
			mon_seq.x_j4=mon_vif.x_j4;
			mon_seq.x_j5=mon_vif.x_j5;
			mon_seq.x_j6=mon_vif.x_j6;
			mon_seq.x_j7=mon_vif.x_j7;


			mon_seq.X_R0_reg=mon_vif.X_R0_reg;
		    mon_seq.X_R1_reg=mon_vif.X_R1_reg;
		    mon_seq.X_R2_reg=mon_vif.X_R2_reg;
		    mon_seq.X_R3_reg=mon_vif.X_R3_reg;
		    mon_seq.X_R4_reg=mon_vif.X_R4_reg;
		    mon_seq.X_R5_reg=mon_vif.X_R5_reg;
		    mon_seq.X_R6_reg=mon_vif.X_R6_reg;
		    mon_seq.X_R7_reg=mon_vif.X_R7_reg;


		    mon_seq.X_j0_reg=mon_vif.X_j0_reg;
		    mon_seq.X_j1_reg=mon_vif.X_j1_reg;
		    mon_seq.X_j2_reg=mon_vif.X_j2_reg;
		    mon_seq.X_j3_reg=mon_vif.X_j3_reg;
		    mon_seq.X_j4_reg=mon_vif.X_j4_reg;
		    mon_seq.X_j5_reg=mon_vif.X_j5_reg;
		    mon_seq.X_j6_reg=mon_vif.X_j6_reg;
		    mon_seq.X_j7_reg=mon_vif.X_j7_reg;
			
			mon_port.write(mon_seq);

			end
			
		endtask

	endclass 
endpackage 