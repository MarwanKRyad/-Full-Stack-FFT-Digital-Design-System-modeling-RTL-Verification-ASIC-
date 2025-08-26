package config_pack;
import uvm_pkg::*;
`include "uvm_macros.svh";
	class config_obj extends uvm_object;
		`uvm_object_utils(config_obj );
		virtual the_interface vif;
		function new (string name="config_obj ");
			super.new(name);
		endfunction 
	endclass 
	
endpackage 