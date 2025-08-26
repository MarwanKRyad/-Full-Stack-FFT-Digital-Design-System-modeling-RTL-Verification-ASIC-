package test_pack;
import uvm_pkg::*;
import env_pack::*;
import config_pack::*;
import seq_pkg::*;




`include "uvm_macros.svh";
	class test extends uvm_test;
		`uvm_component_utils(test);
		env env_obj;
		config_obj the_object;
		seq the_seq ;
		int i=0;

		function new (string name="test",uvm_component parent=null);
			super.new(name,parent);
		endfunction

		function void build_phase(uvm_phase phase);
		 	super.build_phase(phase);
		 	env_obj=env::type_id::create("env_obj",this);
			the_object=config_obj::type_id::create("the_object");
			the_seq=seq::type_id::create("the_seq");
			if(!(uvm_config_db#(virtual the_interface)::get(this, "", "interface", the_object.vif)))
			`uvm_fatal("build_phase","test failed to get config object")
			uvm_config_db#(config_obj)::set(this, "*", "CFG",the_object );

		 endfunction 

		 task run_phase(uvm_phase phase);
		 	super.run_phase(phase);
		 	phase.raise_objection(this);

		 	repeat(100)
		 	begin
		 		i++;
		 	`uvm_info("run_phase",$sformatf("loop number %0d",i),UVM_MEDIUM);
			the_seq.start(env_obj.agent_env.sequencer_comp);


		 	end
		
		 	
		 	phase.drop_objection(this);
		 endtask

	endclass 
endpackage 
