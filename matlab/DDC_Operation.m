clc;
clear
close all;
fs=400e6;
ts=1/fs;
duration=1e-6;
t=0:ts:(duration-ts);
rfdc_freq=30e6;
rfdc_input=sin(2*pi*rfdc_freq*t);
%dds o/p 50MHz
f_out=50e6;
duration=1e-6;
t=0:1/fs:(duration-1/fs);
dds_out=sin(2*pi*f_out*t);
%multiply rfdc and dds
mul_sgl=rfdc_input.*dds_out;
%lpf
lpcutoff=25e6/(fs/2);
firorder=64;
fir_coeff=fir1(firorder,lpcutoff,'low',hamming(firorder+1));
mag_sgl=sin(2*pi*20e6*t)+sin(2*pi*80e6*t);
filtered_signal=filter(fir_coeff,1,mul_sgl);
%fft signal 
NFFT=1024;
fft_sgl=fft(filtered_signal,NFFT);
% seperate real and img components
% real_part=real(fft_sgl);
% imag_part=imag(fft_sgl);
%apply slicing 
% constant=1;
% real_sliced=constant*sign(real_part);
% imag_sliced=constant*sign(imag_part);
%bubble sort 
magnitude=abs(fft_sgl(1:NFFT/2));
% sorted_mag=magnitude;

[Peak_value, Index] = max(magnitude);
Prev_Peak = magnitude(Index-1);
Next_Peak = magnitude(Index+1);

Bin = Index -1;

Del_bin = (Next_Peak - Prev_Peak)/(2*(2*Peak_value - Prev_Peak - Next_Peak));

Interpolated_bin = Bin + Del_bin;

Interpolated_freq = Interpolated_bin*(fs/NFFT);

figure;
subplot(3,2,1);
plot(t*1e9,rfdc_input);
xlabel('time(ns)');
ylabel('amplitude');
title('rfdc input');
grid on;
subplot(3,2,2);
plot(t*1e9,dds_out);
xlabel('time(ns)');
ylabel('amplitude');
title('dds output');
grid on;
subplot(3,2,3);
plot(t*1e9,mul_sgl);
xlabel('time(ns)');
ylabel('amplitude');
title('mul signal');
grid on;
subplot(3,2,4);
plot(t*1e9,filtered_signal);
xlabel('time(ns)');
ylabel('magnitude');
title('lowpass filter');
grid on;
subplot(3,2,5);
f_axis=(0:NFFT-1)*(fs/NFFT)/1e6;
plot(f_axis(1:NFFT/2),abs(fft_sgl(1:NFFT/2)));
xlabel('freq(MHz)');
ylabel('FFT baseband');
title('FFT');
grid on;
