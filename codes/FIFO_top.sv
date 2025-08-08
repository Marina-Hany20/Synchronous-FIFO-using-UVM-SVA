import uvm_pkg::*;
`include "uvm_macros.svh"
import FIFO_test_pkg::*;
module FIFO_top;
bit clk;
initial begin
	clk=0;
	forever
	#1 clk=~clk;
end
FIFO_if FIFOif(clk);
FIFO DUT (FIFOif.data_in, FIFOif.wr_en, FIFOif.rd_en, clk, FIFOif.rst_n, FIFOif.full, FIFOif.empty, FIFOif.almostfull, FIFOif.almostempty, FIFOif.wr_ack, FIFOif.overflow, FIFOif.underflow, FIFOif.data_out);
bind FIFO FIFO_assertions FIFO_assertions_inst (FIFOif.data_in, FIFOif.wr_en, FIFOif.rd_en, clk, FIFOif.rst_n, FIFOif.full, FIFOif.empty, FIFOif.almostfull, FIFOif.almostempty, FIFOif.wr_ack, FIFOif.overflow, FIFOif.underflow);
initial begin
	uvm_config_db#(virtual FIFO_if)::set(null, "uvm_test_top", "FIFO_IF", FIFOif);
	run_test("FIFO_test");
end
endmodule	