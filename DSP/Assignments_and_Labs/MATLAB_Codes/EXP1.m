clc;
clear;
close all;

% Define numerator (b) and denominator (a) coefficients for IIR Filter
b_iir = [2];
a_iir = [1 2 3];

% Define frequency range (-pi to pi)
w = -pi:0.01:pi;

% Compute complex frequency response
[h_iir, w_iir] = freqz(b_iir, a_iir, w);

% --- Plotting Results ---
figure('Name', 'IIR Filter Frequency Response', 'NumberTitle', 'off');

% Magnitude Response Plot
subplot(2, 1, 1);
plot(w_iir / pi, 20*log10(abs(h_iir)), 'b', 'LineWidth', 1.5);
title('Magnitude Response');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
grid on;

% Phase Response Plot
subplot(2, 1, 2);
plot(w_iir / pi, angle(h_iir) * (180/pi), 'r', 'LineWidth', 1.5);
title('Phase Response');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Phase (degrees)');
grid on;

% Add overall figure title
sgtitle('Frequency Response of IIR Filter');