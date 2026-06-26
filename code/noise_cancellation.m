clc;
clear;
close all;

% Time and signal
t = 0:0.01:1;
signal = sign(sin(2*pi*5*t)); % Digital signal

% Add noise
noise = 0.5*randn(size(t));
noisy_signal = signal + noise;

% Noise Power Calculation
noise_power = mean(noise.^2);
disp(['Noise Power is: ', num2str(noise_power)]);

% Threshold
threshold = 0.2;

if noise_power < threshold
    disp('Low Noise Detected');
else
    disp('High Noise Detected');
end

% Filtering (Moving Average)
filtered_signal = zeros(size(noisy_signal));

for i = 3:length(noisy_signal)
    filtered_signal(i) = mean(noisy_signal(i-2:i));
end

% Plot 1: Original
figure;
plot(signal);
title('Original Digital Signal');

% Plot 2: Noisy
figure;
plot(noisy_signal);
title('Noisy Signal');

% Plot 3: Filtered
figure;
plot(filtered_signal);
title('Filtered Signal (Noise Reduced)');

% Plot 4: Comparison
figure;
plot(signal, 'b'); hold on;
plot(noisy_signal, 'r');
plot(filtered_signal, 'g');
legend('Original', 'Noisy', 'Filtered');
title('Signal Comparison');
