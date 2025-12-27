module controller( input clk,
                  input logic ACLR_n,
                   input logic ACLR,
                  input logic En,
                   input logic E,
                   output logic [1:0] mux_adder,
                   output logic mux_reg
                   );
  
  enum logic [2:0] {S_ACLR_n,ACLRE1,ACLRE0,Even_count,odd_count} state,next;
  
      
  always_comb
    begin 
      
   if(ACLR==1'b0)
    begin
        unique  case(state)
           S_ACLR_n:
             begin 
                if(E==1'b1 )
                    begin
                          mux_adder=2'b10;
                          mux_reg=1'b1;
                          next=Even_count;
                    
                      end
                  else 
                        begin
                          
                           mux_adder=2'b00;
                           mux_reg=1'b1;
                           next=odd_count;
                          
                          end
                      
              end
        Even_count:
          begin
      
             if(E==1'b1 )
                  begin
                    
                     mux_adder=2'b01;
                     mux_reg=1'b0;
                     next=Even_count;
                    
                   end
            else 
                 begin
                   
                      mux_adder=2'b00;
                      mux_reg=1'b0;
                      next=odd_count;
                      
                
                  end
     
      
      
         end
        
        
         
      odd_count:
         begin
      
           if(E==1'b1 )
              begin
                     mux_adder=2'b00;
                     mux_reg=1'b0;
                     next=Even_count;
                    
              end
         else 
              begin
                      mux_adder=2'b01;
                      mux_reg=1'b0;
                      next=odd_count;
              end
        
      
      end
      
      ACLRE1:
        begin
            if(E==1'b0)
               begin
              
                    mux_adder=2'b00;
                    mux_reg=1'b0;
                    next=odd_count;
              
                end
          else
              begin
              
                    mux_adder=2'b01;
                    mux_reg=1'b0;
                    next=odd_count;
              
            end
          
        end
      ACLRE0:
       begin
          if(E==1'b0)
            begin
                     mux_adder=2'b01;
                     mux_reg=1'b0;
                     next=odd_count;
                        
            
            end
          else
            begin
              
                        mux_adder=2'b00;
                        mux_reg=1'b0;
                        next=Even_count;
              
            end
          
       end
         endcase
        
        
   end
       else 
          begin
             if(E==1)
                 begin
                     next=ACLRE1;
                     mux_adder=2'b10;
                     mux_reg=1'b1;
                          
                    end
                 else
                     begin
                              next=ACLRE0;
                              mux_adder=2'b00;
                              mux_reg=1'b1;
                          
                     
                     end
           
           
           
           
         end
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
 
    end
  
  
  
  
  
  
  always_ff @(posedge clk,negedge ACLR_n)
    begin
      if(!ACLR_n)
        state<=S_ACLR_n;
      else if(En==1'b1)
        state<=next;
        else
          state<=state;
      
      
      
    end
  
  
  
  
  
  
  
  endmodule
