
module NLC(bus.NLC_bus b);
  always_comb
    begin
      b.ai=~(b.xk[3-0]|b.xk[3-1]|b.xk[3-2]|b.xk[3-3]);
      b.z[1]=~(b.xk[3-0]|b.xk[3-1]);
      
      b.z[0]=~(((~b.xk[3-1])& b.xk[3-2]) | b.xk[3-0]);
      
      
      
      
    end
endmodule
