


clc;
clear all;
close all;
% شبیه‌سازی: مقایسه گیرنده بهینه و ساده برای 
% BPSK
num_bits = 10000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1; % مدولاسیون BPSK
fs = 10; Ts = 1;
upsampled = upsample(bpsk_mod, fs);
pulse = ones(1, fs); % پالس مستطیلی
transmitted = conv(upsampled, pulse, 'same');
SNR_dB_vec = 0:2:20;
ber_optimal = zeros(size(SNR_dB_vec));
ber_simple = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = transmitted + sqrt(noise_var)*randn(size(transmitted));
    
    % گیرنده بهینه (فیلتر تطبیقی)
    matched_output = conv(received, fliplr(pulse), 'same');
    samples = matched_output(fs:fs:end);
    demod_optimal = (samples < 0);
    ber_optimal(i) = sum(bits ~= demod_optimal) / num_bits;
    
    % گیرنده ساده (نمونه‌برداری مستقیم)
    samples_simple = received(fs:fs:end);
    demod_simple = (samples_simple < 0);
    ber_simple(i) = sum(bits ~= demod_simple) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_optimal, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'گیرنده بهینه (Matched Filter)');
hold on;
semilogy(SNR_dB_vec, ber_simple, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'گیرنده ساده');
title('مقایسه BER برای گیرنده بهینه و ساده در BPSK');
xlabel('SNR (dB)'); ylabel('BER');
legend('show'); grid on;