/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*
FIFO Empty module
a. rclk :Read clock signal
b. rinc :Read enable signal.
c. rrst_n:Reset signal
d. rq2_wptr:write pointer code passed in by synchronization module
e. rempty :Output FIFO null signal
f. raddr :Binary read address output to RAM
g. rptr :Gray code output to write clock field
*/
//   Port Signals 
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

module FIFO_Empty#(parameter width_ptr=5)(input logic rclk,
                   input logic rinc ,
                  input logic rrst_n,
                  input logic [width_ptr:0] rq2_wptr,
                  output logic [width_ptr-1:0]  raddr ,
                  output logic [width_ptr:0] rptr,
                  output logic  rempty
                 );
  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  logic  [width_ptr:0]  b_g_converter; //wire to wptr reg after  binary to grey converstion
  logic  [width_ptr:0] next_addr; //  next addres 
  logic   [width_ptr:0]  binary_counter; // binary counter reg
  
  ////////////////////////// binary to grey converter////////////////////////////////////////////////////////////////
  always_comb
    begin
      b_g_converter = (next_addr >>1)^ next_addr;   
    end
  // ////////////////////////////////////////binary counter /////////////////////////////////////////////////////////
  always_comb
    begin
      next_addr= binary_counter +(!rempty & rinc);
    end
  // ////////////////////////////////////////empty logic////////////////////////////////////////////////////////////
  always_comb
    begin
      rempty= (rq2_wptr==rptr);  
      
    end
  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // read address .MSB is used for warp over deetection
  assign  raddr=binary_counter[width_ptr-1:0];
  
  always_ff @(posedge rclk, negedge rrst_n)
  begin
    if (!rrst_n)
      begin
       binary_counter<=0;
        rptr<=0;
      end
    else
      begin
        binary_counter<=next_addr;
        rptr<= b_g_converter;
      end
    
    
    
  end
endmodule
