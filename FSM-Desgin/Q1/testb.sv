module top;
  logic clk=1 ;
  logic rst;
  logic [31:0] n;
  logic [31:0] factorial;
  factorial_module  m_ut(.*);
  always
    begin
      #5;clk=~clk;
      
    end
  task self_check(input [31:0] check);
    if(check==factorial)
      $display("test pass");
               else
                 $display("test fail");
               endtask
               
               
               
               initial 
                 begin
                   $dumpfile("dump.vcd"); $dumpvars;
                   $monitor("clk=%d  fac= %d    ",clk,factorial);
                   @(negedge clk); rst=1;#1;rst=0;#1;rst=1;#1;
                   n=32'd5;
                   #60;
                   self_check(120);
                   $finish;
                   
                   
                 end
endmodule
