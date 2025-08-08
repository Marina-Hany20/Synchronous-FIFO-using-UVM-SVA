package FIFO_seq_item_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import shared_pkg::*;
class FIFO_seq_item extends uvm_sequence_item;
`uvm_object_utils(FIFO_seq_item)
logic [FIFO_WIDTH-1:0] data_out;
logic clk, wr_ack, overflow, full, empty, almostfull, almostempty, underflow; 
rand logic reset, wr_en, rd_en;
rand logic [FIFO_WIDTH-1:0] data_in; 
integer RD_EN_ON_DIST, WR_EN_ON_DIST;
function new(string name = "FIFO_seq_item", input int RD_EN_ON_DIST=30, input int WR_EN_ON_DIST=70);
	super.new(name);
    this.RD_EN_ON_DIST=RD_EN_ON_DIST;
    this.WR_EN_ON_DIST=WR_EN_ON_DIST;		
endfunction
function string convert2string();
	return $sformatf("%s reset=0b%0b, data_in=0b%0b, wr_en=0b%0b, rd_en=0b%0b, wr_ack=0b%0b, overflow=0b%0b, underflow=0b%0b, full=0b%0b, empty=0b%0b, almostfull=0b%0b, almostempty=0b%0b, data_out=0b%0b",super.convert2string(), reset, data_in, wr_en, rd_en, wr_ack, overflow, underflow, full, empty, almostfull, almostempty, data_out);	
endfunction
constraint reset_c {
    reset dist {0:/10, 1:/90};  
}   
constraint wr_en_c {
    wr_en dist {0:/100-WR_EN_ON_DIST, 1:/WR_EN_ON_DIST};
}
constraint rd_en_c {
    rd_en dist {0:/100-RD_EN_ON_DIST, 1:/RD_EN_ON_DIST};
}	
endclass
endpackage