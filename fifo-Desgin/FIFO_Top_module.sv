// asynchronous FIFO
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//Author : Abdullah Jhatial
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////



`include"dual_port_SRAM.sv"
`include"read_Domain_to_write_syn.sv"
`include"write_Domain_to_read_syn.sv"
`include"FIFO_full.sv"
`include"FIFO_empty.sv"
// //////////////////////////////////////////////////////////////////////////////////////////////////////////
/*
a. wdata : write data
b. winc : write enable
c. wclk : write clk
d. wrst_n : write reset active low used for binary counter and gray counter in Full condition module
e. rinc : read enable signal
f. rclk : read clock
g. rrst_n : read reset active low used for binary counter and gray  counter in Empty condition 
h. rdata  : data from ram 
i. wfull: flag for full
j. rempty: flag for empty 

Port signals
*/
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
module FIFO_top_module #(parameter address_size=5,data_size=5)
                        (input logic [data_size-1:0]wdata,
                         input logic winc, 
                         input logic  wclk,
                         input logic wrst_n,
                         input logic rinc ,
                         input logic rclk,
                         input logic rrst_n,
                         input logic  [data_size-1:0] rdata,
                         output logic wfull,
                          output  logic rempty);
  
  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
  // declear wires for inter connection of modules
  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
  logic wclken;
  logic [address_size:0] wq2_rptr;
  logic [address_size:0]rq2_wptr;
  logic [address_size:0] rptr;
  logic [address_size:0] wptr;
  
  logic [address_size-1:0] raddr;
  logic [address_size-1:0] waddr;
  /// wclken sig for memory  write enable when full and winc condition satisfied
  assign wclken = winc & !wfull;
  

  read_to_write_domian #( .address_size(address_size))  rtwd_ut(.wclk(wclk),
                                                                .wrst_n(wrst_n),
                                                                .rptr(rptr),
                                                                .wq2_rptr(wq2_rptr));
  
  write_to_read_domain #(.address_size(address_size)) wtrd_ut(.rclk(rclk),
                                                .rrst_n(rrst_n),
                                                .wptr(wptr),
                                                .rq2_wptr(rq2_wptr));
  
  FIFO_Full#( .width_ptr(address_size))  fifo_full_ut(.wclk(wclk),
                                                      .wrst_n(wrst_n),
                                                      .winc(winc),
                                                      .wq2_rptr(wq2_rptr),
                                                      .wfull(wfull),
                                                      .waddr(waddr),
                                                      .wptr(wptr));
  FIFO_Empty#( .width_ptr(address_size)) fifo_empty_ut(.rclk(rclk),
                                                       .rinc(rinc),
                                                       .rrst_n(rrst_n),
                                                       .rq2_wptr(rq2_wptr),
                                                       .raddr(raddr),
                                                       .rptr(rptr),
                                                       .rempty(rempty));
  
 
 
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // Dual port with syn write and asyn read with write enable signal
  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  dual_port_SRAM  #(.address_size(address_size),.data_size(data_size)) ram_ut(.wclken(wclken),
                                                     .wclk(wclk),
                                                     .raddr(raddr),
                                                     .waddr(waddr),
                                                     .rdata(rdata),
                                                     .wdata(wdata)
                                                    
                                                    );
endmodule
