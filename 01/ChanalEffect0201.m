% مبحث ۱.۲: ویژگی‌های کانال‌های ارتباطی
% این مبحث مدل‌های کانال مثل
% AWGN، fading 
% را معرفی می‌کند.
% شبیه‌سازی‌ها روی کانال
% AWGN
% تمرکز دارند

% انتقال سیگنال از کانال
% AWGN 
% با 
% SNR
% های
% مختلف
% Plot: BER vs SNR (منحنی پایه برای کانال).

%%
clc; clear all; close all;
% شبیه‌سازی 1: اثر کانال
% AWGN
% با
% SNR
% های
% مختلف
%%
SNR_dB_vec = 0:2:20;  % بردار SNR
ber_vec = zeros(size(SNR_dB_vec));
num_bits = 10000;  % برای دقت بیشتر

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    bits = randi([0 1], num_bits, 1);
    modulated = 2*bits - 1;
    SNR = 10^(SNR_dB/10);
    noise_var = 1 / (2 * SNR);
    noise = sqrt(noise_var) * randn(num_bits, 1);
    received = modulated + noise;
    demodulated = (received < 0);
    errors = sum(bits ~= demodulated);
    ber_vec(i) = errors / num_bits;
end

% رسم منحنی BER vs SNR (قابلیت plot: عملکرد کانال)
figure;
semilogy(SNR_dB_vec, ber_vec, 'b-o', 'LineWidth', 2);
title('نرخ خطای بیت (BER) در مقابل SNR برای کانال AWGN');
xlabel('SNR (dB)');
ylabel('BER');
grid on;