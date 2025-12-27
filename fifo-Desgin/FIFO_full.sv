/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*
FIFO Full modul port 
a. wclk:Write clock signal
b.winc:Write enable signal
c. wrst_n :Reset Signal
d. wq2_rptr :read pointer code passed in by synchronization module
e. wfull:Output FIFO signal
f. waddr:Read address output to RAM
g. wptr:Gray code output to write clock field
*/ 
// Port signals
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
module FIFO_Full#(parameter width_ptr=5)
                 (input logic wclk,
                  input logic wrst_n,
                  input logic winc,
                  input logic [width_ptr:0] wq2_rptr,
                  output logic wfull,
                  output logic [width_ptr-1:0]waddr,
                  output logic [width_ptr:0] wptr
                  
                     );
  logic  [width_ptr:0]  b_g_converter; //wire to wptr reg after  binary to grey converstion
  logic  [width_ptr:0] next_addr; //  next addres 
  logic   [width_ptr:0]  binary_counter; // binary counter reg
  
  
  
   
// //////////////////incrementing  addres by +1 ////////////////////////////////////////////////////////////////
  always_comb
    begin
      next_addr= binary_counter+(!wfull & winc);
    end
 
  // //////////////////////////////binary to grey////////////////////////////////////////////////////////////// 
  always_comb
    begin
      b_g_converter=(next_addr>>1)^next_addr;
    end
  
  ////////////////////////full logic, 2MSb are differnt and reaming bit are differnt /////////////////////////////

  always_comb
    begin
      wfull=(wptr[width_ptr:width_ptr]^wq2_rptr[width_ptr:width_ptr])&
      (wptr[width_ptr-1:width_ptr-1]^wq2_rptr[width_ptr-1:width_ptr-1])&
      ((wptr[width_ptr-2:0]==wq2_rptr[width_ptr-2:0]));   
    end
  
  // Write address to dual port ram ; wires from binary_counter reg , -1 because we added extra bit for warp over detection ////
  
  assign waddr=binary_counter[width_ptr-1:0];
    
    
    /////////////////////////////////// registe for binary counter and wptr///////////////////////////////////////////////////////
    
  always_ff @(posedge wclk,negedge wrst_n)
    begin
    if(!wrst_n)
      begin
      binary_counter<=0;
      wptr<=0;
      end
    else
    begin
      binary_counter<=next_addr;
      wptr<= b_g_converter;
    end
    end
endmodule
