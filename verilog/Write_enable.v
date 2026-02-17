//This code here is used to indicate the Data_Ordering block that received samples are legit.

`timescale 1ns / 1ps
module Wr_enable(
input wire clk,
input wire rst,
output reg Wr_en
);
 
reg[9:0]out = 0;

always @ (posedge clk)begin
   if(rst)
     Wr_en = 1'b0;
   else begin
     out <= out+1;
     if (out[9:8]==2'b00)
        Wr_en = 1'b1;
     else
        Wr_en = 1'b0;
     end    

   end 
 endmodule
