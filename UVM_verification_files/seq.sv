package seq_pkg;
import seq_item_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh";
	class seq extends uvm_sequence #(seq_item);
		`uvm_object_utils(seq);
		seq_item The_seq_item;

		function new (string name="seq");
			super.new(name);
		endfunction

		task body;
			The_seq_item=seq_item::type_id::create("The_seq_item");
			repeat(400)
			begin
			start_item(The_seq_item);
			assert(The_seq_item.randomize());
			finish_item(The_seq_item);	
			end
		

		endtask 
	endclass 
endpackage 
