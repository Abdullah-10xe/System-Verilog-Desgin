`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/31/2024 03:35:14 AM
// Design Name: 
// Module Name: test_shifter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
//Author Abdullah _jhatial Email:abdullahjhatial92@gmail.com

module test_combinational_shifter();
    reg [7:0] a;reg [2:0]amount ;reg Shift_direction;    wire  [7:0] Shifted_output ;
     shifter_with   s (.a (a),.Shift_direction (Shift_direction),.m(amount),.Shifted (Shifted_output));
   integer f;
    initial 
    begin
    f=$fopen("out.txt");
    repeat (10)
 begin
   a=$random%255;amount=$random($time)%8;Shift_direction=$random($time)%2;#25;
   if(Shift_direction==1)
   begin
   if(Shifted_output!=a<<amount)
   begin
   $fwrite(f,"miss match at input =  %b  ,direction =%b  ,amount = %d , output =%b \n", a,Shift_direction,amount,Shifted_output);
   end
   end
    if(Shift_direction==0)
     begin
     if(Shifted_output!=a>>amount)
     begin
     $fwrite(f,"miss match at input =  %b  ,direction =%  ,amount = %d , output =%b \n", a,Shift_direction,amount,Shifted_output);
     end
     end
  end
  $fclose(f);
$stop;
   end
endmodule
