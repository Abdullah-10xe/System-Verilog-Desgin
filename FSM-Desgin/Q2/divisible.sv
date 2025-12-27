module detector import typedefs::*;(input logic s_in,input logic clk ,input logic  rst_,output logic detected);
  
  state state_;
  state next_;
  always_ff @(posedge clk or negedge rst_)
    begin
    if(!rst_)
      state_<=str;
  else
    state_<=next_;
    end
  
  
  always_comb 
    begin
      case(state_)  //next state logic 
        str:begin 
          if(s_in==1'b1) 
            next_=s1;               
      else 
            next_=str;
        end
        s1:begin if(s_in==1'b1)             
            next_=s0;            
          
      else 
       next_=s2;
        end
       
      s2:begin if(s_in==1'b1) 
       next_=s2;             
      else 
            next_=s1;
        end
        s0:begin if(s_in==1'b1) 
        
            next_=s1;            
         
      else 
            next_=s0;
        end
      
      endcase
     
      
      
      
    end
    always_comb //out put logic
      begin
        case(state_)
        str:detected =0;
          s1:begin if(s_in==0)
              detected=0;
          else 
            detected=1;
          end
          s2: detected =0;
          s0: begin
            if(s_in==0) detected=1;
            else
              detected=0;
          end
        endcase 
      end
          
        
        
        
        
        endmodule
      
      
      
      
      

  
  






