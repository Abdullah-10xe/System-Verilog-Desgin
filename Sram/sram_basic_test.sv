// Code your testbench here
// or browse Examples
module test;
  parameter n=8;
  parameter depth=2**n;
  logic clk=0;
  logic rst;
  logic CS;
  logic RD;
  logic WE;
  logic [n-1:0] datain;
  logic [n-1:0]  Addr;
  logic [n-1:0]  dataOut;
  sram  #(n,depth) dut (.clk,.rst,.CS,.RD,.WE,.datain,.Addr,.dataOut);
  always 
    begin
      #5;clk=~clk;
    end
  initial 
    begin
      @(negedge clk)
      rst=1'b1;
      Addr=8'b00101110;
      @(negedge clk)
       rst=1'b0;
      
      CS=1'b1; 
      RD=1'b1;
      #1;
      $display(" data_out =%d " ,dataOut); //expect zero
      #10;
       @(negedge clk)
      WE=1'b1;
      datain=8'b00000001;
       @(negedge clk)
        CS=1'b1; 
      RD=1'b1;
      #1;
      $display(" data_out =%d " ,dataOut); //expect 1
      #10;
      $finish;
      
      
    end
endmodule
