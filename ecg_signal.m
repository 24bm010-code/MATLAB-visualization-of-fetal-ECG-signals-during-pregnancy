clc;
clear;
close all;

% Step 1: Simulate a fetal ECG signal
fs = 500;               % sampling frequency in Hz
t = 0:1/fs:10;          % 10 seconds of data
fetal_ecg = 0.6*sin(2*pi*1.2*t) + 0.3*sin(2*pi*2.5*t); % simulated fECG
noise = 0.1*randn(size(t));  % add some noise
signal = fetal_ecg + noise;

% Step 2: Plot the simulated fECG signal
figure;
plot(t, signal, 'b');
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Simulated Fetal ECG Signal');
grid on;

% Step 3: Optional: Zoom in on first 2 seconds for better visualization
figure;
plot(t(1:1000), signal(1:1000), 'r');
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Zoomed Fetal ECG Signal (First 2 seconds)');
grid on;