package shared_pkg;
int correct_count=0, error_count=0, test_finished=0;
parameter FIFO_WIDTH = 16;
parameter FIFO_DEPTH = 8;	
localparam max_fifo_addr = $clog2(FIFO_DEPTH);	
endpackage