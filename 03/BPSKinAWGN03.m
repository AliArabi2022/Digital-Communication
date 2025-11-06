% مبحث ۳.۳: مدل کانال
% AWGN
% این بخش روی کانال
% AWGN
% تمرکز دارد
% (شبیه‌سازی‌های فصل ۱ و ۲ این را پوشش داده‌اند).
% Plot: BER vs SNR.


% شبیه‌سازی ۱:
% BPSK 
% در کانال
% AWGN


SNR_dB_vec = 0:2:20;
ber_vec = zeros(size(SNR_dB_vec));
num_bits = 10000;

for i = 1:length(SNR_dB_vec)
    bits = randi([0 1], num_bits, 1);
    bpsk_mod = 2*bits - 1;
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    noise = sqrt(noise_var) * randn(num_bits,1);
    received = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    demodulated = (received < 0);
    ber_vec(i) = sum(bits ~= demodulated) / num_bits;
end


% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('BER برای BPSK در کانال AWGN');
xlabel('SNR (dB)'); ylabel('BER'); grid on;

%%
% رسم هیستوگرام (قابلیت plot)
figure;
histogram(noise, 50, 'Normalization', 'pdf');
title('توزیع نویز AWGN');
xlabel('مقدار نویز'); ylabel('چگالی احتمال'); grid on;
