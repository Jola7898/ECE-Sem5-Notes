x1 = [1 2 3 4];
x2 = [1 1 1];

L1 = length(x1);
L2 = length(x2);
N = max(L1,L2);

x1_N = [x1 zeros(1, N - L1)];
x2_N = [x2 zeros(1, N - L2)];

r = zeros(1, N);
for n = 1:N
    for i = 1:N
        j = mod(n - i, N);
        r(n) = r(n) + x1_N(i) * x2_N(j + 1);
    end
end

subplot(3, 1, 1);
stem(x1_N, 'k', 'filled');
title('Input Sequence x1(n)');
xlabel('Sample Index (n)');
ylabel('Amplitude');
grid on;

subplot(3, 1, 2);
stem(x2_N, 'k', 'filled');
title('Input Sequence x2(n)');
xlabel('Sample Index (n)');
ylabel('Amplitude');
grid on;

subplot(3, 1, 3);
stem(r, 'k', 'filled');
title('Circular Convolution Output r(n)');
xlabel('Sample Index (n)');
ylabel('Amplitude');
grid on;
