////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*
Read clock domain to write clock domain synchronization module
a. rptr :Gray code address pointer passed in by null determination module
b. wclk :External incoming write clock signal
c. wrst_n:External incoming write reset signal
d. wq2_rptr:Gray code address pointer output to the full judgment module
  */
//                 Port Signals
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////







module read_to_write_domian #(parameter address_size=5)
                           (  input logic wclk ,// write clock
                              input logic wrst_n , // external  reset write
                            input logic [address_size:0]rptr,// read pointer 
                            output logic [address_size:0] wq2_rptr);//  wq2_rptr to clk domain
  
  logic [address_size:0]  wq2_rptr1;// First reg in data syn 
  
  always_ff @(posedge wclk,negedge wrst_n )
    begin
      if(!wrst_n)
        begin
          wq2_rptr1<=0;
          wq2_rptr<=0;
        end
      else
        begin
          wq2_rptr1<=rptr;
          wq2_rptr<=wq2_rptr1;
          
          
        end
    end
endmodule
