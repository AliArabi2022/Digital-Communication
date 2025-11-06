
% Plot: BER در مقابل طول پاسخ ضربه.
% شبیه‌سازی ۲: اثر طول حافظه کانال
num_bits = 10000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
length_vec = 1:5;
ber_vec = zeros(size(length_vec));

for l = 1:length(length_vec)
    h = ones(length_vec(l),1)/sqrt(length_vec(l)); % پاسخ ضربه نرمال‌شده
    received = conv(bpsk_mod, h, 'same') + sqrt(noise_var)*randn(num_bits,1);
    demodulated = (received < 0);
    ber_vec(l) = sum(bits ~= demodulated) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
plot(length_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('نرخ خطای بیت در مقابل طول حافظه کانال');
xlabel('طول پاسخ ضربه'); ylabel('BER'); grid on;