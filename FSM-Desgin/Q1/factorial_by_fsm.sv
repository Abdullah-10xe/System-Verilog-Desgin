module factorial_module (input logic  clk ,input logic rst,input logic [31:0] n, output logic  [31:0] factorial);
  enum logic [1:0] {s0,s1,s2}  state,next;
  logic [31:0] sub_reg;
  logic [31:0] mul_reg;
  logic  [31:0]  sub;
  logic [31:0]  mul;
  
  always_comb
    begin
      case(state)
        s0:
          begin
            if(n<32'd2)
              next=s2;
            else
              next=s1;
          end
          s1:
            begin 
              if(sub_reg==32'b1)
                  next=s2;
              else
                  next=s1; 
            end
          s2:next=s0;
          endcase
      
      case(state)
        s0:
          begin
            if(n<32'd2)
              begin
          mul=32'b1;
            sub=32'b1;
            factorial=32'b0; 
              end
            else
               mul=n;
            sub=n;
              factorial=32'b0; 
          end
             
            
        s1:
          begin
            if(sub_reg >1)
              begin
                sub=sub_reg-1;
                mul=sub*mul_reg;
                factorial=32'b0;
              end
            else
              begin
              sub=sub_reg;
                mul=mul_reg;
                factorial=32'b0;
              end
          end
            s2:factorial=mul_reg;
          
            endcase
      
    end
  
  
  
  
  
  
  
  
  
  always_ff @(posedge clk, negedge rst)
    begin
      
      if(!rst)
        begin
        
        state<=s0;
         sub_reg<=0;
         mul_reg<=0;
        end
        else
          begin
          state<=next;
          sub_reg<=sub;
          mul_reg<=mul;
          end
      
      
    end
  
  
endmodule
