clc; close all; 

N = 10; % 10-point DFT
x = [1 3 5 1 5 2];
L = length(x);
x_N = [x zeros(1, N - L)]; %10-Point Form of Input Signal


c = zeros(N, N);
for k = 1:N
    for n = 1:N
        c(k, n) = exp(-2 * pi * 1i * (k - 1) * (n - 1) / N);
    end
end

r = c * x_N';

subplot(2, 1, 1);
stem(abs(r), 'k', 'filled');
title('Magnitude of DFT');
grid on;

subplot(2, 1, 2);
stem(angle(r), 'k', 'filled');
title('Phase of DFT');
grid on;