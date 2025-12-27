module counter5(input logic clk,input logic clr,output logic [3:0] count);
  always_ff @(posedge clk,negedge clr)
    begin
      if(!clr)
        count<=0;
      else
        begin
          if(count==5)
        count<=4'b0;
      else
        count<=count+1;
        
        end 
      
         
    end
endmodule
