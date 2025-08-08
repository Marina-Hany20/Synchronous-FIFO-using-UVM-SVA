package FIFO_scoreboard_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import FIFO_seq_item_pkg::*;
import shared_pkg::*;
class FIFO_scoreboard extends uvm_scoreboard;
`uvm_component_utils(FIFO_scoreboard)
uvm_analysis_export #(FIFO_seq_item) sb_export;
uvm_tlm_analysis_fifo #(FIFO_seq_item) sb_fifo;
FIFO_seq_item seq_item_sb;
int correct_count=0, error_count=0;
logic [FIFO_WIDTH-1:0] data_out_ref;
bit [FIFO_WIDTH-1:0] mem_ref [FIFO_DEPTH-1:0];
bit [max_fifo_addr-1:0] wr_ptr_ref, rd_ptr_ref;
bit [max_fifo_addr:0] count_ref;
function new(string name = "FIFO_scoreboard", uvm_component parent = null);
	super.new(name, parent);	
endfunction
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	sb_export = new("sb_export", this);
	sb_fifo = new("sb_fifo", this);
endfunction
function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	sb_export.connect(sb_fifo.analysis_export);
endfunction
task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever begin
		sb_fifo.get(seq_item_sb);
		ref_model(seq_item_sb);
		if(data_out_ref !== seq_item_sb.data_out) begin
			`uvm_error("run_phase", $sformatf("Comparsion faild, Transaction received by the DUT:%s while the reference out:0b%0b", seq_item_sb.convert2string(), data_out_ref));
			error_count++;
		end
		else begin
			`uvm_info("run_phase", $sformatf("Correct FIFO out:%s", seq_item_sb.convert2string()), UVM_HIGH);
			correct_count++;
		end
	end
endtask
task ref_model(FIFO_seq_item seq_item_chk);
	if (!seq_item_chk.reset) begin
		count_ref = 0;
		rd_ptr_ref=0 ;
		wr_ptr_ref=0;
	end 
	else begin
		if(seq_item_chk.wr_en && count_ref!=FIFO_DEPTH) begin
			mem_ref[wr_ptr_ref] = seq_item_chk.data_in; 
			wr_ptr_ref = wr_ptr_ref + 1;
		end
		if(seq_item_chk.rd_en && count_ref != 0)begin
			data_out_ref = mem_ref[rd_ptr_ref];
			rd_ptr_ref = rd_ptr_ref + 1;
		end
		if(seq_item_chk.wr_en && !seq_item_chk.rd_en && count_ref!=FIFO_DEPTH)
			count_ref++;
		else if(!seq_item_chk.wr_en && seq_item_chk.rd_en && count_ref!=0)
			count_ref--;
		else if (seq_item_chk.wr_en && seq_item_chk.rd_en &&count_ref==FIFO_DEPTH)
			count_ref--; 
		else if (seq_item_chk.wr_en && seq_item_chk.rd_en && count_ref==0) 
			count_ref ++; 
	end
endtask
function void report_phase(uvm_phase phase);
	super.report_phase(phase);
	`uvm_info("report_phase", $sformatf("Total Successful Transactions:%0d", correct_count), UVM_MEDIUM);
	`uvm_info("report_phase", $sformatf("Total Failed Transactions:%0d", error_count), UVM_MEDIUM);
endfunction
endclass
endpackage