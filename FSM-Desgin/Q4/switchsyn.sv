module switch_syn import typedefs::*; (input logic bi,input logic clk,input logic rst_,output logic bo);
  state state_;
  state next_;
  
  
  always_ff @(posedge clk,negedge rst_)
    begin
      
      if(!rst_)
        state_<=s0;
      else
        state_<=next_;
      
      
    end
  always_comb
    begin
      
      case(state_)
        s0: if(bi==1'b1) begin
          next_=s1;
        end
            else 
              
              begin 
           
                next_=s0;
                
                
              end
          s1:
            
            if(bi==1'b1) begin 
          
          next_=s2;
        end
            else 
              
              begin 
               
                next_=s0;
                
                
              end
            
            
            
            
            
          s2:
          
      if(bi==1'b1) begin 
          
          next_=s2;
        end
            else 
              
              begin 
                
                next_=s0;
                
                
              end
          default :
            begin   
              next_=s3;
            
            
            
            end
      endcase
      
      
      
      case(state_)
        s0:bo=1'b0;
          s1:bo=1'b1;
          s2:bo=1'b0;
        default : bo=1'bx;
        
      endcase
        
        
      
      
    end
endmodule
