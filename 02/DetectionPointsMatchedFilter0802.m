% شبیه‌سازی ۲: تشخیص با فیلتر تطبیقی
num_bits = 100;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
fs = 10; upsampled = upsample(bpsk_mod, fs);
pulse = ones(1, fs);
filtered = conv(upsampled, pulse, 'same');
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = filtered + sqrt(noise_var)*randn(size(filtered));
matched_output = conv(received, fliplr(pulse), 'same');
samples = matched_output(fs:fs:end);
demodulated = samples < 0;

% رسم نقاط تشخیص (قابلیت plot)
figure; stem(1:num_bits, samples, 'b'); title('نقاط تشخیص فیلتر تطبیقی');
xlabel('نمونه'); ylabel('دامنه'); grid on;

ber = sum(bits ~= demodulated) / num_bits;
disp(['BER با فیلتر تطبیقی: ' num2str(ber)]);