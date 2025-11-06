% شبیه‌سازی ۲: گیرنده همبستگی برای BPSK
% Plot: خروجی همبستگی و BER.
%%
% شبیه‌سازی ۲: گیرنده همبستگی برای BPSK
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
fs = 10; Ts = 1;
upsampled = upsample(bpsk_mod, fs);
pulse = ones(1, fs);
transmitted = conv(upsampled, pulse, 'same');
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = transmitted + sqrt(noise_var)*randn(size(transmitted));
% همبستگی
corr_output = zeros(num_bits,1);
for i = 1:num_bits
    start_idx = (i-1)*fs + 1;
    end_idx = i*fs;
    corr_output(i) = sum(received(start_idx:end_idx) .* pulse');
end
demodulated = (corr_output < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم خروجی همبستگی (قابلیت plot)
figure;
stem(1:num_bits, corr_output, 'b-', 'LineWidth', 1.5);
title('خروجی گیرنده همبستگی برای BPSK');
xlabel('نمونه'); ylabel('مقدار همبستگی'); grid on;

disp(['BER با گیرنده همبستگی: ' num2str(ber)]);