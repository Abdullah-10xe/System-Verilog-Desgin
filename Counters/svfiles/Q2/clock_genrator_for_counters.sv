
module clock(input logic [3:0]count,
                           logic [3:0]countsLSB,
                           logic [3:0] countsMSB ,  
                    output logic clk_slsb,// clock for second lsb digit
                           logic clk_smsb,// clock for second Msb digit
                           logic clk_min );// clock for second  mint_counter 
                   
always_comb
    begin
      if(count==4'b0000)
             clk_slsb=1'b1;
      else 
             clk_slsb=1'b0;
      if(countsLSB==4'b0000)
             clk_smsb=1'b1;
      else
             clk_smsb=1'b0;
      if(countsMSB==4'b0000 && countsLSB==4'b0000)
            clk_min=1'b1;
      else
              clk_min=1'b0;
      
    end
  
  
  
endmodule 
