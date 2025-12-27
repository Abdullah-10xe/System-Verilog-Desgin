`include"datapath.sv"
`include "controller.sv"
module warp(     input logic clk ,
                 input logic ACLR_n,
                 input logic ACLR ,
                 input logic En,
                 input logic E,
                 output logic [7:0] count   );
  
  
  logic [1:0] mux_adder;
  logic  mux_reg;
  controller  data_path_controller(.clk,.ACLR_n,.ACLR,.En,.E,.mux_adder, .mux_reg);
                  
                   
  counter Even_odd_counter(.clk ,.En,.ACLR_n,.mux_adder,.mux_reg,.count);
endmodule
  
