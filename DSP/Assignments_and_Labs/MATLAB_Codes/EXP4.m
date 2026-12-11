% --- MAIN SCRIPT ---
Fs = 1000;            % Sampling frequency
T = 1/Fs;             % Sample time
L = 1000;             % Length of signal
t = (0:L-1)*T;        % Time vector

% Sum of a 50 Hz sinusoid and a 120 Hz sinusoid
y = 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);

NFFT = 2^nextpow2(L); % Next power of 2 from length of y

% Call your custom DIT-FFT function
Y = mditfft(y)/L;

% Frequency vector (NFFT/2 points)
f = (Fs/2) * linspace(0, 1, NFFT/2);

% Plot single-sided amplitude spectrum
plot(f, 2*abs(Y(1:NFFT/2)))
title('Single-Sided Amplitude Spectrum of y(t)')
xlabel('Frequency (Hz)')
ylabel('|Y(f)|')
grid on

% --- LOCAL FUNCTIONS (Must be at the bottom of the script) ---
function y = mditfft(x)
    m = nextpow2(length(x)); 
    n = 2^m;
    
    % Zero-pad if necessary
    if length(x) < n
        x = [x, zeros(1, n - length(x))];
    end
    
    % Bit-reversal permutation
    nxd = bin2dec(fliplr(dec2bin((1:n)-1, m))) + 1;
    y = x(nxd);
    
    % Radix-2 Decimation-in-Time FFT stages
    for mm = 1:m
        le = 2^mm; 
        le2 = le/2;
        w = exp(-1i * 2 * pi / le); % Basic twiddle factor for stage
        u = 1;
        
        for j = 1:le2
            for k = j:le:n
                kp = k + le2;
                t = y(kp) * u;
                y(kp) = y(k) - t;
                y(k) = y(k) + t;
            end
            u = u * w;
        end
    end
end