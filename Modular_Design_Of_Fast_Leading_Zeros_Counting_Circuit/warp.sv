// Code your design here
// Code your design here
`include"BNE.sv"
`include"NLC.sv"
`include"interface.sv"
`include"mux.sv"

module warp(input logic [31:0]data, output logic [4:0]count);
  logic [1:0] out;
  
   bus  NLCx0(); 
   bus NLCx1(); 
   bus NLCx2();
   bus NLCx3();
   bus NLCx4(); 
   bus NLCx5();
   bus NLCx6(); 
   bus NLCx7();
   bus bx();
  assign NLCx0.xk = data[31:28];
  assign NLCx1.xk = data[27:24];
  assign NLCx2.xk = data[23:20];
  assign NLCx3.xk = data[19:16];
  assign NLCx4.xk = data[15:12];
  assign NLCx5.xk = data[11:8];
  assign NLCx6.xk = data[7:4];
  assign NLCx7.xk = data[3:0];
  
 assign bx.a={NLCx7.ai,NLCx6.ai,NLCx5.ai,NLCx4.ai,NLCx3.ai,NLCx2.ai,NLCx1.ai,NLCx0.ai};
  BNE ut_BNE(.bx(bx));
  NLC ut_NLC0(.b(NLCx0));
  NLC ut_NLC1( .b(NLCx1));
  NLC ut_NLC2(.b(NLCx2));
  NLC ut_NLC3( .b(NLCx3));
  NLC ut_NLC4( .b(NLCx4));
  NLC ut_NLC5( .b(NLCx5));
  NLC ut_NLC6 ( .b(NLCx6));
  NLC ut_NLC7(.b(NLCx7));
mux1 muxudt(.ymux(bx.y),.z0(NLCx0.z),.z1(NLCx1.z),.z2(NLCx2.z),   .z3(NLCx3.z),.z4(NLCx4.z),.z5(NLCx5.z),.z6(NLCx6.z),      .z7(NLCx7.z),.out_mux(out));
  
 
  assign count={bx.y,out};
  
endmodule
  
