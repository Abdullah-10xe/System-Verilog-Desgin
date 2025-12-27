module factorial import typedefs::*;(  input logic clk,
                  input logic rst ,
                  input logic [31:0] n,
                  input [31:0]sub_memory,
                  output logic [1:0] sub_mux,
                  output logic [1:0] mul_mux,
                  output logic [31:0] fsm_out,
                  input logic [31:0] mul_memory,
 

 output  state_ state,
  state_ next
  );
  always_ff @(posedge clk,negedge rst)
    begin
      if(!rst)
        state<=s0;
     else 
       state<=next;
    end
  
  
  
  always_comb
    begin
      
      unique case(state)
        s0:begin
          if(n==1||n==0)
            begin
          sub_mux=2'b00;
         mul_mux=2'b00;
            next=s2;
            end
          else
            begin
            next=s1;
         sub_mux=2'b10;
         mul_mux=2'b10;
            
          
    end
        end
        s1:begin
          if (sub_memory==1)
            begin
            next=s2;
           sub_mux=2'b00;
         mul_mux=2'b01;
            end
          else
            begin
             sub_mux=2'b01;
         mul_mux=2'b01;
            next=s1;
            end
         
        end
          s2:begin 
            next=s0;
              sub_mux=2'b00;
         mul_mux=2'b01;
  
        end
       endcase 

         end
  
  
  always_comb 
    begin
      if(state==s2)
        fsm_out=mul_memory;
        else
          fsm_out=32'd0;
    end
           
endmodule
        
        
 
  
  
