clc;
clear all
close all

% شبیه‌سازی ۲: MLSE برای BPSK با ISI
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
h = [0.6; 0.4];
SNR_dB_vec = 0:2:20;
ber_vec = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = conv(bpsk_mod, h, 'same') + sqrt(noise_var)*randn(num_bits,1);
    % MLSE ساده با فرض دو حالت
    demodulated = zeros(num_bits,1);
    for j = 2:num_bits
        possible = [-1, 1];
        min_error = inf;
        best_bit = 0;
        for b = possible
            est = h(1)*bpsk_mod(j) + h(2)*bpsk_mod(j-1);
            error = norm(received(j) - est);
            if error < min_error
                min_error = error;
                best_bit = b;
            end
        end
        demodulated(j) = (best_bit < 0);
    end
    ber_vec(i) = sum(bits(2:end) ~= demodulated(2:end)) / (num_bits-1);
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('BER برای MLSE در کانال با ISI');
xlabel('SNR (dB)'); ylabel('BER'); grid on;