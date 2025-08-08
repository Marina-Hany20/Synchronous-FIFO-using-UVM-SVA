package FIFO_main1_sequence_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import FIFO_seq_item_pkg::*;
import shared_pkg::*;
class FIFO_main1_sequence extends uvm_sequence #(FIFO_seq_item);
`uvm_object_utils(FIFO_main1_sequence)
FIFO_seq_item seq_item;
function new(string name = "FIFO_main1_sequence");
	super.new(name);		
endfunction
task body();
	repeat(10) begin
		seq_item = FIFO_seq_item::type_id::create("seq_item");
		seq_item.wr_en=1;
		seq_item.wr_en.rand_mode(0);
		seq_item.rd_en=0;
		seq_item.rd_en.rand_mode(0);
		seq_item.reset=1;
		seq_item.reset.rand_mode(0);
		start_item(seq_item);
		assert(seq_item.randomize());
		finish_item(seq_item);
	end
endtask		
endclass	
endpackage