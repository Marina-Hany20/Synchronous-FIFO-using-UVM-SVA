import shared_pkg::*;
module FIFO_assertions(data_in, wr_en, rd_en, clk, rst_n, full, empty, almostfull, almostempty, wr_ack, overflow, underflow);
input [FIFO_WIDTH-1:0] data_in;
input clk, rst_n, wr_en, rd_en;
input reg wr_ack, overflow, underflow;
input full, empty, almostfull, almostempty;
always_comb begin
  if(!rst_n) begin
    a_reset: assert final(DUT.wr_ptr==0 && DUT.rd_ptr==0 && DUT.count==0 && overflow == 0 && wr_ack == 0 && underflow==0);
    c_reset: cover final(DUT.wr_ptr==0 && DUT.rd_ptr==0 && DUT.count==0 && overflow == 0 && wr_ack == 0 && underflow==0);
  end
end
property p2;
	@(posedge clk) disable iff(!rst_n)
	(wr_en && DUT.count < FIFO_DEPTH) |=> (DUT.wr_ptr==$past(DUT.wr_ptr)+1'b1);
endproperty
property p3;
	@(posedge clk) disable iff(!rst_n)
	!(wr_en && DUT.count < FIFO_DEPTH) |=> (wr_ack==0);
endproperty
property p4;
	@(posedge clk) disable iff(!rst_n)
	(full & wr_en) |=> (overflow);
endproperty
property p5;
	@(posedge clk) disable iff(!rst_n)
	!(full & wr_en) |=> (overflow==0);
endproperty
property p6;
	@(posedge clk) disable iff(!rst_n)
	(rd_en && DUT.count != 0) |=> (DUT.rd_ptr == $past(DUT.rd_ptr) + 1'b1);
endproperty
property p7;
	@(posedge clk) disable iff(!rst_n)
	(empty && rd_en) |=> (underflow);
endproperty
property p8;
	@(posedge clk) disable iff(!rst_n)
	(( ({wr_en, rd_en} == 2'b10) && !full) || ( ({wr_en, rd_en} == 2'b11) && empty)) |=> (DUT.count==$past(DUT.count)+1'b1);
endproperty
property p9;
	@(posedge clk) disable iff(!rst_n)
	(( ({wr_en, rd_en} == 2'b01) && !empty) || ( ({wr_en, rd_en} == 2'b11) && full)) |=> (DUT.count==$past(DUT.count)-1'b1);
endproperty
property p10;
	@(posedge clk) disable iff(!rst_n)
	(rd_en && wr_en && !full && !empty) |=> (DUT.count==$past(DUT.count));
endproperty
property p11;
	@(posedge clk) disable iff(!rst_n)
	!(empty && rd_en) |=> (underflow==0);
endproperty	
property p12;
	@(posedge clk)
	(DUT.count == FIFO_DEPTH) |-> (full);
endproperty
property p13;
	@(posedge clk)
	(DUT.count == 0) |-> (empty);
endproperty
property p14;
	@(posedge clk)
	(DUT.count == FIFO_DEPTH-1) |-> (almostfull);
endproperty
property p15;
	@(posedge clk)
	(DUT.count == 1) |-> (almostempty);
endproperty
property p16;
	@(posedge clk)
	!(DUT.count == FIFO_DEPTH) |-> (full==0);
endproperty
property p17;
	@(posedge clk)
	!(DUT.count == 0) |-> (empty==0);
endproperty
property p18;
	@(posedge clk)
	!(DUT.count == FIFO_DEPTH-1) |-> (almostfull==0);
endproperty
property p19;
	@(posedge clk)
	!(DUT.count == 1) |-> (almostempty==0);
endproperty
property p20;
	@(posedge clk) disable iff(!rst_n)
	(wr_en && DUT.count < FIFO_DEPTH) |=> (wr_ack==1);
endproperty
property p21;
	@(posedge clk) disable iff(!rst_n)
	!(wr_en && DUT.count < FIFO_DEPTH) |=> (DUT.wr_ptr==$past(DUT.wr_ptr));
endproperty
property p22;
	@(posedge clk) disable iff(!rst_n)
	!(rd_en && DUT.count != 0) |=> (DUT.rd_ptr == $past(DUT.rd_ptr));
endproperty
a_wr_ptr:assert property (p2);
a_nwr_ack:assert property (p3);
a_overflow:assert property (p4);
a_noverflow:assert property (p5);
a_rd_ptr:assert property (p6);
a_underflow:assert property (p7);
a_count_wr:assert property (p8);
a_count_rd:assert property (p9);
a_ncount:assert property (p10);
a_nunderflow:assert property (p11);
a_full:assert property (p12);
a_empty:assert property (p13);
a_almostfull:assert property (p14);
a_almostempty:assert property (p15);
a_nfull:assert property (p16);
a_nempty:assert property (p17);
a_nalmostfull:assert property (p18);
a_nalmostempty:assert property (p19);
a_wr_ack:assert property (p20);
a_nwr_ptr:assert property (p21);
a_nrd_ptr:assert property (p22);
c_wr_ptr:cover property (p2);
c_nwr_ack:cover property (p3);
c_overflow:cover property (p4);
c_noverflow:cover property (p5);
c_rd_ptr:cover property (p6);
c_underflow:cover property (p7);
c_count_wr:cover property (p8);
c_count_rd:cover property (p9);
c_ncount:cover property (p10);
c_nunderflow:cover property (p11);
c_full:cover property (p12);
c_empty:cover property (p13);
c_almostfull:cover property (p14);
c_almostempty:cover property (p15);
c_nfull:cover property (p16);
c_nempty:cover property (p17);
c_nalmostfull:cover property (p18);
c_nalmostempty:cover property (p19);
c_wr_ack:cover property (p20);
c_nwr_ptr:cover property (p21);
c_nrd_ptr:cover property (p22);
endmodule