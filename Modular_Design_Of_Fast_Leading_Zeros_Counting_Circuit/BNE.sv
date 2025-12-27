
module BNE(bus.BNE_bus bx);
 logic a01,a23,a45,a67,a56,a420,a13,a12,a56_420,a13_12_a0;
  always_comb
    begin
      a01=~(bx.a[0]&bx.a[1]);
      a23=~(bx.a[2]&bx.a[3]);
      a45=~(bx.a[4]&bx.a[5]);
      a67=~(bx.a[6]&bx.a[7]);
      bx.y[2]= (~(a01|a23));
      bx.y[1]=~(((~a23)&a45) | a01);
      
      a56=  ~( (~bx.a[6])&bx.a[5]);
      
      a420=~((~(bx.a[2]&bx.a[4]&bx.a[0])));
      
      a13=  (~(bx.a[1]&bx.a[3]));
      a12= (~(bx.a[1]&(~bx.a[2])));
      a56_420= (~( a56 & a420));
      a13_12_a0=(~(a13 & a12 & bx.a[0]));
      bx.y[0]=(~((a56_420) & ( a13_12_a0 )));
      bx.Q=~ ((~(bx.y[2] & (~(a45|a67)))));
      
      
    end
    endmodule
