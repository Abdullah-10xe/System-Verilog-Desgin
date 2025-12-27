module counter(input logic clk,
               input logic En,
               input logic ACLR_n,
               input logic [1:0] mux_adder,
               input mux_reg,output logic [7:0] count);
  
  logic [7:0] mux_reg_out;
  logic [7:0]mux_out;
  logic [7:0] add;
  

  always_comb
    begin
      
      case(mux_adder)
        2'b00:mux_out<=8'b00000001;
        2'b01:mux_out<=8'b00000010;
        2'b10:mux_out<=8'b00000000;
        2'b11:mux_out<=8'b00000001;
      endcase
      
      case(mux_reg)
        1'b0:mux_reg_out=count;
        1'b1:mux_reg_out=1'b0;
      endcase
      
      add=mux_reg_out+mux_out;
      
      
    end




  always_ff @(posedge clk,negedge ACLR_n)
    begin
      
      if(!ACLR_n)
          count<=8'b00000000;
      else if(En==1'b1)
          count<=add;
      else
          count<=count;
      
      
    end
  endmodule
