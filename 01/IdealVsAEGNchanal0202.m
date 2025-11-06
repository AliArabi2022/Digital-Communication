% شبیه‌سازی ۲: مقایسه کانال ایده‌آل
% vs AWGN
% Plot: سیگنال ارسالی vs دریافتی.




% شبیه‌سازی 2: مقایسه کانال بدون نویز و
% AWGN
clc;
clear all;
close all;


num_bits = 500;
bits = randi([0 1], num_bits, 1);
modulated = 2*bits - 1;

% کانال ایده‌آل
received_ideal = modulated;

% کانال AWGN با SNR=5 dB
SNR_dB = 5;
SNR = 10^(SNR_dB/10);
noise_var = 1 / (2 * SNR);
noise = sqrt(noise_var) * randn(num_bits, 1);
received_awgn = modulated + noise;

% رسم مقایسه (قابلیت plot: تفاوت کانال‌ها)
t = 1:length(modulated);
figure;
plot(t, received_ideal, 'g-', 'LineWidth', 2); hold on;
plot(t, received_awgn, 'r--', 'LineWidth', 2);
title('مقایسه سیگنال در کانال ایده‌آل و AWGN');
xlabel('زمان');
ylabel('آمپلیتود');
legend('ایده‌آل', 'AWGN (SNR=5 dB)');
grid on;