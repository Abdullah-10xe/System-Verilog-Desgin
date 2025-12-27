// ///////////////////////////////Basic test for Check FUll and Empty check///////////////////////////////////////////////

module top_tb;
  
  localparam address_size = 4;
  localparam data_size = 8;
  logic rrst_n;
  logic wrst_n;
  logic winc=1'b0;
  logic rinc=1'b0;
  logic wclk=1'b1;
  logic rclk=1'b1;
  logic wfull;
  logic rempty;
  logic [data_size- 1: 0] wdata;
  logic [data_size - 1: 0] rdata;
    FIFO_top_module #(address_size,data_size) fifo_top_inst( 
                                         
                                         .wclk(wclk),
                                         .wrst_n(wrst_n),
                                         .rclk(rclk),
                                         .rrst_n(rrst_n),
                                         .winc(winc),
                                         .wdata(wdata),
                                         .rinc(rinc),
                                         .rdata(rdata),
                                         .wfull(wfull),
                                         .rempty(rempty)
                        );
  
  
  
  
  ///////////////////////////////////////// read CloCk////////////////////////////////////////////////////
always
  begin
    #10;rclk=~rclk;
  end
   
  ///////////////////////////////////////// write CloCk////////////////////////////////////////////////////
  always
  begin
    #20;wclk=~wclk;
  end
   
  ///////////////////////////////////////// rest task ////////////////////////////////////////////////////
  task rest_w_n();
    rrst_n=1'b1;
    wrst_n=1'b1;
    #2;
     rrst_n=1'b0;
    wrst_n=1'b0;
    #2;
     rrst_n=1'b1;
    wrst_n=1'b1;
    
  endtask
   
  ///////////////////////////////////////// write on data in fifo with Full falge check  ///////////////////////////////////////////////////
  task write(input [7:0] in);
    if(wfull==1'b0)
      begin
    winc=1'b1;
    wdata=in;
    @(posedge wclk)
     #3; winc=1'b0;
      end
    else
      $display("fifo is full");
  endtask
   ///////////////////////////////////////// read data from fifo with empty check  ///////////////////////////////////////////////////
task read();
    rinc=1'b0;
  if(rempty==0)
    begin
  @(posedge rclk)
  rinc=1'b1;
   @(posedge rclk)
      rinc=1'b0;
  #2;
  
    end
  else
    $display(" fifo is empty");
             endtask
             
 

  
  initial
    begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
    
    rest_w_n();
      write(8'd0);//000
      write(8'd1);//001
      write(8'd2);
      write(8'd3);
      write(8'd4);
      write(8'd5);
      write(8'd6);
      write(8'd7);
      write(8'd8);
      write(8'd9);
      write(8'd10);
      write(8'd11);
      write(8'd12);
      write(8'd13);
      write(8'd14);
      write(8'd15);
      write(8'd16);//full expected
      @(negedge rclk)
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();
      read();// empty
      write(8'd16); // write agin
      read(); // read agin
      
    
    #1000;
    $finish;
  end
  
  
endmodule
