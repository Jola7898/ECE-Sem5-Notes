clc; clear; close all;
pkg load signal;
% Low Pass FIR Filter
Fs = 8000;
N = 30;
fc = 1000;
Wc = fc/(Fs/2);
% Filter coefficients
b_rect = fir1(N, Wc, 'low', ones(N+1,1));
b_hamm = fir1(N, Wc, 'low', hamming(N+1));
b_hann = fir1(N, Wc, 'low', hann(N+1));
% Display coefficients
disp('Rectangular Window:'); disp(b_rect);
disp('Hamming Window:'); disp(b_hamm);
disp('Hanning Window:'); disp(b_hann);
% Frequency response - magnitude only
[H1,f] = freqz(b_rect,1,1024,Fs);
[H2,~] = freqz(b_hamm,1,1024,Fs);
[H3,~] = freqz(b_hann,1,1024,Fs);
figure;
plot(f,20*log10(abs(H1)+eps),'r'); hold on;
plot(f,20*log10(abs(H2)+eps),'b');
plot(f,20*log10(abs(H3)+eps),'g');
grid on;
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
title('Low Pass FIR Filter - fc = 1000 Hz');
legend('Rectangular','Hamming','Hanning');
hold off;

clc; clear; close all;
pkg load signal;
% High Pass FIR Filter
Fs = 8000;
N = 30;
fc = 800;
Wc = fc/(Fs/2);
% Filter coefficients
b_rect = fir1(N, Wc, 'high', ones(N+1,1));
b_hamm = fir1(N, Wc, 'high', hamming(N+1));
b_hann = fir1(N, Wc, 'high', hann(N+1));
% Display coefficients
disp('Rectangular Window:'); disp(b_rect);
disp('Hamming Window:'); disp(b_hamm);
disp('Hanning Window:'); disp(b_hann);
% Frequency response - magnitude only
[H1,f] = freqz(b_rect,1,1024,Fs);
[H2,~] = freqz(b_hamm,1,1024,Fs);
[H3,~] = freqz(b_hann,1,1024,Fs);
figure;
plot(f,20*log10(abs(H1)+eps),'r'); hold on;
plot(f,20*log10(abs(H2)+eps),'b');
plot(f,20*log10(abs(H3)+eps),'g');
grid on;
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
title('High Pass FIR Filter - fc = 800 Hz');
legend('Rectangular','Hamming','Hanning');
hold off;
