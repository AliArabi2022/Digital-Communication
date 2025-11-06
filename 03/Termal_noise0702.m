clc;
close all;
clear all;
% شبیه‌سازی ۲: اثر نویز حرارتی
num_bits = 10000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
noise = sqrt(noise_var)*randn(num_bits,1);
received = bpsk_mod + noise;
demodulated = (received < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم هیستوگرام نویز (قابلیت plot)
figure;
histogram(noise, 50, 'Normalization', 'pdf');
title('توزیع نویز حرارتی');
xlabel('مقدار نویز'); ylabel('چگالی احتمال'); grid on;

disp(['BER با نویز حرارتی: ' num2str(ber)]);