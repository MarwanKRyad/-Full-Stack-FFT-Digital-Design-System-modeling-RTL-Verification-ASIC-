package driver_pack;
import uvm_pkg::*;
`include "uvm_macros.svh";
import seq_item_pkg::*;

	class driver extends uvm_driver #(seq_item);
		`uvm_component_utils(driver);
		seq_item my_seq_item;

		virtual the_interface driver_vif;

		function new (string name="driver",uvm_component parent=null );
			super.new(name,parent);
		endfunction 


	

		task run_phase(uvm_phase phase );
			super.run_phase(phase);
			my_seq_item=seq_item::type_id::create("my_seq_item");
			forever begin
			seq_item_port.get_next_item(my_seq_item);
			driver_vif.rst_n=my_seq_item.rst_n;
			driver_vif.x_R0=my_seq_item.x_R0;
			driver_vif.x_R1=my_seq_item.x_R1;
			driver_vif.x_R2=my_seq_item.x_R2;
			driver_vif.x_R3=my_seq_item.x_R3;
			driver_vif.x_R4=my_seq_item.x_R4;
			driver_vif.x_R5=my_seq_item.x_R5;
			driver_vif.x_R6=my_seq_item.x_R6;
			driver_vif.x_R7=my_seq_item.x_R7;	
			driver_vif.x_j0=my_seq_item.x_j0;
			driver_vif.x_j1=my_seq_item.x_j1;
			driver_vif.x_j2=my_seq_item.x_j2;
			driver_vif.x_j3=my_seq_item.x_j3;
			driver_vif.x_j4=my_seq_item.x_j4;
			driver_vif.x_j5=my_seq_item.x_j5;
			driver_vif.x_j6=my_seq_item.x_j6;
			driver_vif.x_j7=my_seq_item.x_j7;				
			@(negedge (driver_vif.clk));
			seq_item_port.item_done();
			end
		endtask

	endclass 
	
endpackage 