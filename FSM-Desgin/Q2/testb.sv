
module mut();
logic s_in=0;
 logic clk=0;
  logic rst_;
  logic detected;
  detector module_test(.*);
  int status=0;
  bit [31:0] rem_i=32'b0;
always 
  begin
   #5; clk=~clk;
    
    
  end
  function void display_status();
    if(status>0)
      $display("%d time failed to detect devisible number",status);
    else
      $display(" Pass: Finsihing test with Zero fail test and  number tested =%d",rem_i);
      
  endfunction
  task self_test(bit in);
    rem_i=rem_i<<1;
    rem_i[0]=s_in;
    if(in!==detected)
      status=status+1;
     else 
       status=status;
    
  endtask
   
 
  task rst();
    @(negedge clk)
    rst_=1'b1;
     #1;
    rst_=1'b0;
  #1;rst_=1'b1;
    s_in=1'b0;
    
  endtask
  
  initial
    begin
   $dumpfile("dump.vcd");
  $dumpvars(0);

      rst();
      @(posedge clk)
     s_in=1'b1;// first inp
      #1; self_test(0);
         
      @(posedge clk)
   s_in=1'b0;        
      #1; self_test(0);
      
         @(posedge clk)
   s_in=1'b0;
      #1; self_test(0);
          @(posedge clk)
   s_in=1'b1;
      #1; self_test(1);
      
   display_status();
      
      $finish;
      
    end 
  
  
  
  
  
  
  

endmodule

