//This code here is used to latch the exact number of samples

`timescale 1ns / 1ps
module last(
    input wire clk,
    input wire reset, 
    input wire tvalid,
    output reg tlast
    );
reg [9:0]count=0;
always@(posedge clk)
begin
 if (reset)
 begin
       count<=10'd0;
       tlast<=1'b0;
 end
 else if (tvalid)
 begin
//  if(count<10'd1023) begin
//        count<=count+1'b1;
        if(count==10'd1022) begin
            tlast<=1'b1;
            count<=count+1'b1;
        end
        else if (count==10'd1023)begin
            tlast<=1'b0;
            count<=10'd0;
        end
        else begin
            tlast<=1'b0;
            count<=count+1'b1;
        end
 end
 else 
 begin 
        tlast<=1'b0;
 end
end 
endmodule
