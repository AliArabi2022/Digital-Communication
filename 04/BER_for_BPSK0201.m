% شبیه‌سازی ۱: مقایسه
% BER 
% نظری و عملی برای
% BPSK

SNR_dB_vec = 0:1:20;
ber_sim = zeros(size(SNR_dB_vec));
ber_theory = zeros(size(SNR_dB_vec));
num_bits = 10000000;

for i = 1:length(SNR_dB_vec)
    bits = randi([0 1], num_bits, 1);
    bpsk_mod = 2*bits - 1;
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    demodulated = (received > 0);
    ber_sim(i) = sum(bits ~= demodulated) / num_bits;
    ber_theory(i) = qfunc(sqrt(2*SNR)); % BER نظری
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_sim, 'b-o', SNR_dB_vec, ber_theory, 'r--');
title('مقایسه BER نظری و عملی برای BPSK');
xlabel('SNR (dB)'); ylabel('BER');
legend('شبیه‌سازی', 'نظری'); grid on;