module top import typedefs::*; ;
  logic clk=1;
  logic rst;
  logic [31:0] n;
  logic [31:0] sub_memory;
  logic [1:0] sub_mux;
  logic [1:0] mul_mux;
  logic [31:0] fsm_out;
  logic [31:0] mul_memory;
  logic [31:0] mul_mux_out;
  logic [31:0] sub_mux_out;
  logic [31:0]  sub_memory_in;
  logic [31:0]  mul_memory_in;
  state_ state;
  state_ next;
  factorial f_ut(.clk,.rst,.n,.sub_memory,.sub_mux,.mul_mux,.fsm_out,.mul_memory,.state(state),.next(next));
datapath d_ut(.n(n),.clk(clk),.rst(rst),.sub_mux(sub_mux),.mul_mux(mul_mux),.sub_memory(sub_memory),.mul_memory(mul_memory),.mul_mux_out(mul_mux_out),.sub_mux_out(sub_mux_out),.sub_memory_in(sub_memory_in),.mul_memory_in(mul_memory_in));
  always 
    begin
      #5;clk=~clk;
      
      
      
    end
  task self_check(input bit [31:0] chk);
    if(fsm_out==chk)
      $display("pass %d ",fsm_out);
    else
      $display("fail");
  
    
     $finish; 
  endtask
  initial 
    begin
        $dumpfile("dump.vcd"); $dumpvars;
      $monitor(" rst=%d clk= %d  %d=sub_mux,%d mul_mux %d   %d next ",rst, clk,sub_mux,mul_mux,state,next);
      @(negedge clk)
        n=32'd5;
      rst=1'b1;
      #1;
       rst=1'b0;
      #1;
       rst=1'b1;
      n=32'd5;
      #50;
      self_check(120);
     $finish; 
    end
  
endmodule


