% مبحث ۳.۶: مدل‌های کانال‌های گسسته
% تمرکز روی کانال‌هایی مثل
% BSC.


clc; close all;clear all;

% شبیه‌سازی ۱: کانال
% BSC
% Plot: BER 
% در مقابل احتمال خطا.

num_bits = 10000;
bits = randi([0 1], num_bits, 1);
p_vec = 0:0.05:0.5; % احتمال خطا
ber_vec = zeros(size(p_vec));

for i = 1:length(p_vec)
    p = p_vec(i);
    errors = rand(num_bits,1) < p; % خطاهای تصادفی
    received = xor(bits, errors);
    ber_vec(i) = sum(bits ~= received) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
plot(p_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('BER در کانال BSC');
xlabel('احتمال خطا (p)'); ylabel('BER'); grid on;
%%
% شبیه‌سازی ۲: مقایسه BSC و AWGN
num_bits = 10000;
bits = randi([0 1], num_bits, 1);
SNR_dB_vec = 0:2:20;
ber_bsc = zeros(size(SNR_dB_vec));
ber_awgn = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    % AWGN
    bpsk_mod = 2*bits - 1;
    awgn_rx = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    awgn_demod = (awgn_rx < 0);
    ber_awgn(i) = sum(bits ~= awgn_demod) / num_bits;
    % BSC با احتمال خطا معادل
    p = qfunc(sqrt(SNR));
    errors = rand(num_bits,1) < p;
    bsc_rx = xor(bits, errors);
    ber_bsc(i) = sum(bits ~= bsc_rx) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_awgn, 'b-o', SNR_dB_vec, ber_bsc, 'r-s');
title('مقایسه BER در کانال‌های AWGN و BSC');
xlabel('SNR (dB)'); ylabel('BER');
legend('AWGN', 'BSC'); grid on;