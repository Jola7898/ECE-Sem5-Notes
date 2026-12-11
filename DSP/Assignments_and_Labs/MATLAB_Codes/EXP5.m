clc; clear; close all;
% Define filter order
N = 20;
% Generate Window Functions
w_rect = rectwin(N);
w_tri = triang(N);
w_hamm = hamming(N);
w_black = blackman(N);
% Plotting Time Domain
figure('Name', 'Window Functions in Time Domain');
subplot(2,2,1); stem(w_rect); title('Rectangular Window'); xlabel('n'); ylabel('w[n]');
subplot(2,2,2); stem(w_tri); title('Triangular Window'); xlabel('n'); ylabel('w[n]');
subplot(2,2,3); stem(w_hamm); title('Hamming Window'); xlabel('n'); ylabel('w[n]');
subplot(2,2,4); stem(w_black); title('Blackman Window'); xlabel('n'); ylabel('w[n]');
legend('Rectangular', 'Triangular', 'Hamming', 'Blackman'); grid on;
% Frequency Response Analysis
[h_rect, w] = freqz(w_rect, 1);
[h_tri, ~] = freqz(w_tri, 1);
[h_hamm, ~] = freqz(w_hamm, 1);
[h_black, ~] = freqz(w_black, 1);
% Plotting Frequency Domain (Magnitude in dB)
figure('Name', 'Frequency Domain (Spectrum)');
plot(w/pi, 20*log10(abs(h_rect)), 'LineWidth', 1.5); hold on;
plot(w/pi, 20*log10(abs(h_tri)), 'LineWidth', 1.5);
plot(w/pi, 20*log10(abs(h_hamm)), 'LineWidth', 1.5);
plot(w/pi, 20*log10(abs(h_black)), 'LineWidth', 1.5);
title('Magnitude Response Comparison');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
