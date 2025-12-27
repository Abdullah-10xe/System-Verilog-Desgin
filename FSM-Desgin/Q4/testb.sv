module mut;
  logic bi;
  logic clk=1'b1;
  logic rst_;
  logic bo;
  switch_syn   button(.*);
  int status=0;
  always 
    begin
      #5; clk=~clk;
      
    end
  task self_test (input bit in);
    if(bo==in)
      status=status+1;
    else status=status;
  endtask
  function void result();
    $display("systerm fails times =%d",status);
  endfunction
  
  initial
    begin
      	$dumpfile("dump.vcd");
  $dumpvars(0);
      
      $monitor("clk=%d  ,rst_=%d ,bi=%d, bo=%d ",clk,rst_,bi,bo);
    @(negedge clk)
    rst_=1;
  @(negedge clk)
  rst_=0;
  @(negedge clk)
  rst_=1;
      #2;bi=1'b1;  @(posedge clk) self_test(1); 
      @(negedge clk)
      #2;bi=1'b0; @(posedge clk) self_test(0);   
       @(negedge clk)
       #2;bi=1'b1;   @(posedge clk) self_test(1); 
      @(posedge clk) self_test(0); 
      @(negedge clk)
      #2; bi=0;
      
  #100;
      result();
  $finish;
  end
endmodule
  
