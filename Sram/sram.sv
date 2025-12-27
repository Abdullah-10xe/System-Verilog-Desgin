// Code your design here
// Code your design here
// Code your design here
module sram #(parameter n=8,parameter depth=256)(input logic clk,
                      input logic rst,
                      input logic CS,
                      input logic RD,
                      input logic  WE,
                      input logic [n-1:0] datain,
                      input logic [n-1:0] Addr ,
                      output logic [n-1:0] dataOut);
  logic  [7:0] SRAM [depth-1:0];
  always_ff @(posedge clk )
    begin
    if(rst==1'b1)
      begin
        for (int i = 0; i < (depth); i = i + 1)
      SRAM[i] <= 0;
      end
  else
    begin
    if(WE==1'b1 && CS==1'b1)
      SRAM[Addr]<=datain;
      else;
  end
  end
  always_comb
    begin
      if(rst!=1)
        begin
          if(RD==1'b1 && CS==1'b1)
           dataOut=SRAM[Addr];
         else;
    end
      else;
    end
    
endmodule

