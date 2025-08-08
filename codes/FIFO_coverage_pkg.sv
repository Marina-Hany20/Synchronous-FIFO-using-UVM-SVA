package FIFO_coverage_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import FIFO_seq_item_pkg::*;
import shared_pkg::*;
class FIFO_coverage extends uvm_component;
`uvm_component_utils(FIFO_coverage)
uvm_analysis_export #(FIFO_seq_item) cov_export;
uvm_tlm_analysis_fifo #(FIFO_seq_item) cov_fifo;
FIFO_seq_item seq_item_cov;
covergroup fifo_cg();
	wr:coverpoint seq_item_cov.wr_en;
	rd:coverpoint seq_item_cov.rd_en;
	wrack:coverpoint seq_item_cov.wr_ack; 
	ovf:coverpoint seq_item_cov.overflow;
	f:coverpoint seq_item_cov.full; 
	emp:coverpoint seq_item_cov.empty; 
	alf:coverpoint seq_item_cov.almostfull;
	alemp:coverpoint seq_item_cov.almostempty;
	unf:coverpoint seq_item_cov.underflow;
	cross_1:cross wr, rd, wrack{
	illegal_bins wrw= binsof(wr) intersect{0} && binsof(wrack) intersect{1};
	}
	cross_2:cross wr, rd, ovf{
	illegal_bins wro= binsof(wr) intersect{0} && binsof(ovf) intersect{1};
	}
	cross_3:cross wr, rd, f{
	illegal_bins wrf= binsof(rd) intersect{1} && binsof(f) intersect{1};
	}
	cross_4:cross wr, rd, emp;
	cross_5:cross wr, rd, alf;
	cross_6:cross wr, rd, alemp;
	cross_7:cross wr, rd, unf{
	illegal_bins wru= binsof(rd) intersect{0} && binsof(unf) intersect{1};
	}   	
endgroup
function new(string name = "FIFO_coverage", uvm_component parent = null);
	super.new(name, parent);
	fifo_cg=new();	
endfunction
function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	cov_export = new("cov_export", this);
	cov_fifo = new("cov_fifo", this);
endfunction
function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	cov_export.connect(cov_fifo.analysis_export);
endfunction
task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever begin
		cov_fifo.get(seq_item_cov);
		fifo_cg.sample();
	end	
endtask
endclass	
endpackage