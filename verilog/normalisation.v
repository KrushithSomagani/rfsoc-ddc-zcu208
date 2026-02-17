//This code here is used to scale the fft outputs.
//Note: only use this when you select the unscaled option in the FFT ip block.

`timescale 1ns / 1ps
module fft_normalisation(
    input wire clk,
    input wire valid_in,
    input wire [43:0] fft_re,
    input wire [43:0] fft_img,
    output reg valid_out,
    output reg signed [32:0] scaled_fft_re,
    output reg signed [32:0] scaled_fft_img
    );

always@(posedge clk)
begin
if(valid_in==1) begin
valid_out<=1;
scaled_fft_re <= (fft_re>>>10)+(fft_re[10]?1:0);           //plotting fft for 1024(2^10) points 
scaled_fft_img <= (fft_img>>>10)+(fft_img[10]?1:0);        // normalisation can be done by right shifting bits 
end
else begin
valid_out <= 0;
scaled_fft_re <=0;
scaled_fft_img <=0;
end
end
endmodule
