clc;
close all;
Fs=400e6;
Fo=20e6;
num_taps=256;
f_cutoff=21e6;
A=25;
beta=0;
if A>50
    beta = 0.1102*(A-87);
elseif A>=21
    beta = 0.5842*(A-21)^0.4+0.07886*(A-21);
else
    beta =0;
end
f_normalized=f_cutoff/(Fs/2);
b=fir1(num_taps-1,f_normalized,kaiser(num_taps,beta));
freqz(b,1,1024,Fs);
gain=sum(b);
title("FIR Lowpass filter");
//obtained coefficients are written into a COE file
coe_filename='lowpass_16BW.coe';
fid=fopen(coe_filename,'W');
fprintf(fid,'radix=16;\n');
fprintf(fid,'coefdata=\n');
for i=1:length(b)
    coef_int=round(b(i)*2^15);
    if i<length(b)
        fprintf(fid,'%04x,\n',mod(coef_int,2^16));
    else
        fprintf(fid,'%04x;\n',mod(coef_int,2^16));
    end
end
fclose(fid);
