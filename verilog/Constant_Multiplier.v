`timescale 1ns / 1ps
//This code here is used to multiply the peak index with the frequency resolution, NOTE: Frequency resolution depends on FFT size.

module Constant_Multiplier(
    input wire [9:0] Peak_Index,
    output wire [21:0] Freq);
    
    wire [21:0] shift_right2;        
    wire [21:0] shift_right3;       
    wire [21:0] shift_right6; 		
    
     assign shift_right2 = {10'd0, Peak_Index} >> 2;
     assign shift_right3 = {10'd0, Peak_Index} >> 3;
     assign shift_right6 = {10'd0, Peak_Index} >> 6;
         
    assign Freq = (shift_right6 + shift_right3 + shift_right2) ;    
    endmodule
