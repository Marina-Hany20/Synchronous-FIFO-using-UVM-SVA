package FIFO_test_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import FIFO_env_pkg::*;
import FIFO_config_obj_pkg::*;
import FIFO_reset_sequence_pkg::*;
import FIFO_main1_sequence_pkg::*;
import FIFO_main2_sequence_pkg::*;
import FIFO_main3_sequence_pkg::*;
import FIFO_main4_sequence_pkg::*;
import FIFO_seq_item_pkg::*;
class FIFO_test extends uvm_test;
`uvm_component_utils(FIFO_test)
FIFO_env env;
FIFO_config_obj FIFO_config_obj_test;
virtual FIFO_if FIFOif;
FIFO_reset_sequence reset_seq;
FIFO_main1_sequence main1_seq;
FIFO_main2_sequence main2_seq;
FIFO_main3_sequence main3_seq;
FIFO_main4_sequence main4_seq;		
function new (string name = "FIFO_test", uvm_component parent = null);
	super.new(name, parent);
endfunction
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	env = FIFO_env::type_id::create("env", this);
	FIFO_config_obj_test = FIFO_config_obj::type_id::create("FIFO_config_obj_test");
	reset_seq = FIFO_reset_sequence::type_id::create("reset_seq");
	main1_seq = FIFO_main1_sequence::type_id::create("main1_seq");
	main2_seq = FIFO_main2_sequence::type_id::create("main2_seq");
	main3_seq = FIFO_main3_sequence::type_id::create("main3_seq");
	main4_seq = FIFO_main4_sequence::type_id::create("main4_seq");
	if(!uvm_config_db#(virtual FIFO_if)::get(this, "", "FIFO_IF", FIFO_config_obj_test.FIFO_config_vif))
		`uvm_fatal("build_phase", "Test - Unable to get the virtual interface of the FIFO from the uvm_config_db");
	uvm_config_db #(FIFO_config_obj)::set(this, "*", "ABC", FIFO_config_obj_test);
endfunction
task run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
	`uvm_info("run_phase", "Reset Asserted",UVM_LOW)
	reset_seq.start(env.agt.sqr);
	`uvm_info("run_phase", "Reset Deasserted",UVM_LOW)
	`uvm_info("run_phase", "Stimulas Generation Started",UVM_LOW)
	main1_seq.start(env.agt.sqr);
	main2_seq.start(env.agt.sqr);
	main3_seq.start(env.agt.sqr);
	main4_seq.start(env.agt.sqr);
	`uvm_info("run_phase", "Stimulas Generation Ended",UVM_LOW)
	phase.drop_objection(this);
endtask
endclass
endpackage