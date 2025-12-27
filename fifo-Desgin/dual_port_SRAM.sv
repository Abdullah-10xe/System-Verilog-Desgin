/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*
Dual port SRAM module with following ports
 wclken:Write enable
 wclk:Write clock
 raddr:Read address
 waddr:Write address
 wdata:Data written to RAM
 rdata:Data read from RAM
*/
// PORT signals
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
module dual_port_SRAM #(parameter address_size=5, data_size=8)
                     (input logic wclken,
                      input logic wclk,
                      input logic [address_size-1:0] raddr,
                      input logic [address_size-1: 0]waddr,
                      input logic  [data_size-1:0] wdata ,
                      output logic [data_size-1:0] rdata);
  logic [(2**address_size)-1:0] [data_size-1:0] memory; // memory array
  
  
  always_ff @(posedge wclk)
    begin
    if(wclken)
      memory[waddr]<=wdata;
  else;
    end
  assign rdata =memory[raddr];

  
endmodule
