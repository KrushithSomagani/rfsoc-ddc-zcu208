`timescale 1ns / 1ps
//This code here is used to remove the latency caused by the Cordic IP block(i.e., updates index by no of cycles of latency caused)
//Note: Latency differs for different specs.
  module Updated_Index(
        input wire [9:0]Index,
        output reg [9:0]UpdatedIndex);
        
  reg [9:0]intrm_Bin;
 
   always@* begin 
    if (Index >= 10'd42 && Index < 12'd1024) begin
        intrm_Bin = Index - 6'd42 ;
        end
    else if (Index >= 10'd0 && Index <= 10'd41) begin
        intrm_Bin = Index + 10'd982;
        end
    UpdatedIndex = intrm_Bin;
    end
 endmodule
