//This code here is used to trace back the given input frequency

`timescale 1ns / 1ps
module freqmatch(
 input wire [21:0]Freq,
 output reg [21:0]infreq);
reg [21:0]diffreq;
always @*begin
 if (Freq==0)begin
   diffreq<=0;
   infreq<=0;
 end
 else begin
   diffreq<=Freq;
   infreq<=50-diffreq;
 end

end 
endmodule
