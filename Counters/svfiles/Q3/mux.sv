module mux1(input logic [2:0] ymux,
           input [1:0] z0,
           input [1:0] z1,
           input [1:0] z2,
           input [1:0] z3,
           input [1:0] z4,
           input [1:0]z5,
           input [1:0]z6,
           input [1:0] z7,
           output logic [1:0]out_mux);
  always_comb
    begin
      case(ymux)
         3'b000:out_mux=z0;
         3'b001:out_mux=z1;
          3'b010:out_mux=z2;
          3'b011:out_mux=z3;
          3'b100:out_mux=z4;
          3'b101:out_mux=z5;
          3'b110:out_mux=z6;
          3'b111:out_mux=z7;
      endcase
    end
endmodule

