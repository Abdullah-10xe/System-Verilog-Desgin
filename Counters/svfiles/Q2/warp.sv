//`include"d_ff.sv"
`include"counter9.sv"
`include"counter5.sv"
`include"clock_genrator_for_counters.sv"
//M:SS:D formate 
module warp(input clk,
            input clr,
            output logic [3:0]countmin,//M
            output [3:0]countsMSB, //S
            output logic [3:0]countsLSB ,//S
            output logic [3:0] count );//D
  
  logic clk_slsb;
  logic clk_smsb;
  logic clk_min;
       
  
  clock genrator(.count,.countsMSB,.countsLSB,.clk_slsb,.clk_smsb, .clk_min);
  counter9 dsecond(.clk,.clr,.count);//d
  
 
  
  counter9 secondLSB(.clk(clk_slsb),.clr(clr),.count(countsLSB));//2
  
  
  
  counter5 secondMSB(.clk(clk_smsb),.clr(clr),.count(countsMSB));//3
  
  counter9 mindigit(.clk(clk_min),.clr(clr),.count(countmin));
endmodule
