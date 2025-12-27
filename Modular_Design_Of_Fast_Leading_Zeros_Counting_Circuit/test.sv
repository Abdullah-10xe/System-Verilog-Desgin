
module test;
  logic [31:0] data;
  logic [4:0]count;
  warp utest(.data(data),.count(count));
  
  initial 
   begin
     $dumpfile("dump.vcd");
  $dumpvars;
     $monitor("count=%d\n",count);
     data =32'b00000000000000001000000000000001;
     #2;
     $display("connt ==%d    data=%b  ",count,data);
     #100;
      $finish;
   end
endmodule
