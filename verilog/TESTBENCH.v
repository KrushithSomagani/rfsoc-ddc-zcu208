`timescale 1ns / 1ps
module ddcexample_tb();
 reg [15:0]sin;
 reg clk_in1_0;
 wire [21:0]Freq;
 wire [31:0]Peak_Magnitude_0;
 wire [31:0]Peak_Phase_0;
 wire [63:0]fftout;
 wire [31:0]P_0;
// reg [15:0]B;
 wire [31:0]firout;
 wire [15:0]m_axis_data_tuser_0;
 wire [21:0]infreq;
 wire  [63:0]cordicout;
 ddcexample_wrapper uut(.sin(sin),
                        .clk_in1_0(clk_in1_0),
                        .Freq(Freq),
                        .Peak_Magnitude_0(Peak_Magnitude_0),
                        .Peak_Phase_0(Peak_Phase_0),
                        .fftout(fftout),
                        .P_0(P_0),
//                        .B(B),
                        .infreq(infreq),
                        .firout(firout),
                        .cordicout(cordicout),
                        .m_axis_data_tuser_0(m_axis_data_tuser_0));

reg [10:0] address=0;
reg [15:0] memory[0:1001];

//integer f1;
//integer f2;
//integer i=0;

initial begin 
$readmemb("sine_38Mhz.mem",memory);
end   

initial begin 
clk_in1_0=0;
forever #1.25  clk_in1_0=~clk_in1_0;
end

always @(posedge clk_in1_0) begin
    address <= address +1;
    sin <= memory[address];
    if(address==11'd1001) begin
        address<=0;
    end 
end 
//initial begin                                                     // This block can be used to export the simulated waveforms as csv files
// f1=$fopen("fftplot1024points.csv","w");
// f2=$fopen("fftuserplot.csv","w");
// if(f1==0) begin
//  $display("file's empty");
//  $finish;
// end 
//end    
//always @(posedge clk_in1_0) begin
// $fwrite(f1,"%032b\n",dout_0);
// $fwrite(f2,"%015b\n",m_axis_data_tuser_0);
// end 
 
// initial begin
// #11000;
// for(i=0;i<5;i=i+1) begin
// $display("DDS Output = %16b\n", ddsoutput[i]); 
// end
// end
 
//initial begin
// #100000;
// $fclose(f1);
// $fclose(f2);
//end
endmodule
