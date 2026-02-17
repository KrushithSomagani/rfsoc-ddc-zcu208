`timescale 1ns / 1ps
//This code is used to detect the peak magnitude, phase and its corresponding index number i.e Bin number, from the fft output waveform.

module Bubble_Sort(
input wire clk,
input wire [31:0]Magnitude,
input wire [9:0]Index,
input wire [31:0]Phase,
output reg [31:0]Peak_Magnitude,
output reg [9:0]Peak_Index,
output reg [31:0]Peak_Phase);

reg [31:0]temp_magnitude;
reg [9:0]temp_index;
reg [31:0]temp_phase;

initial begin
   Peak_Magnitude = 0;
   Peak_Index = 0;
   Peak_Phase = 0;
   temp_magnitude = 0;
   temp_index = 0;
   temp_phase = 0;
end

always @(posedge clk) begin

if (Index == 12'd0) begin
    temp_magnitude <= 0;
    temp_index <= 0;
    end

if (Index > 12'd3 && Index < 12'd509) begin
    if (Magnitude > temp_magnitude) begin
        temp_magnitude <= Magnitude;
        temp_index <= Index ;   // The index that gives the peak magnitude has gone 42 units forward due to computational delay of CORDIC, so subtract that to get actual peak index
        temp_phase <= Phase;
        end
    end

if (Index == 12'd512) begin
    Peak_Magnitude <= temp_magnitude;
    Peak_Index <= temp_index;
    Peak_Phase <= temp_phase;
    end
end
endmodule
