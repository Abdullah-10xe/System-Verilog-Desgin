


module datapath (input logic [31:0] n,
                input logic clk,
                input logic rst,
                input logic [1:0] sub_mux,
                input logic [1:0] mul_mux,
                output logic [31:0] sub_memory,
                output logic [31:0]  mul_memory,
  
  
                logic [31:0] mul_mux_out,
                logic [31:0] sub_mux_out,
                logic [31:0]  sub_memory_in,
                logic [31:0]  mul_memory_in);
  
  
  
  always_ff @(posedge clk,negedge rst)
    begin
      if(!rst)
        begin
        sub_memory<=32'd0;
      mul_memory <=32'd0;
        end
      else
        begin
         sub_memory<=sub_memory_in;
      mul_memory <=mul_memory_in;
        end
         
    end
  
  always_comb
    begin
    unique case(sub_mux)
      2'b00: sub_mux_out=32'd2;
      2'b01:sub_mux_out=sub_memory;
      2'b10:sub_mux_out=n;  
    endcase
   
 unique  case(mul_mux)
    
  2'b00:mul_mux_out=32'd1;
  2'b01:mul_mux_out=mul_memory;
 2'b10:mul_mux_out=n;
 endcase
  
  
  
  
  sub_memory_in=sub_mux_out-1;
  mul_memory_in=mul_mux_out*sub_memory_in;
  
  
  end
endmodule
  
  
  
