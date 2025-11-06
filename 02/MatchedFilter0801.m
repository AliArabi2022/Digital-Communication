% مبحث ۲.۸: گیرنده‌های بهینه
% تمرکز روی فیلتر تطبیقی
% (matched filter).
% شبیه‌سازی ۱: فیلتر تطبیقی برای
% BPSK
% Plot: خروجی فیلتر تطبیقی.
%%
num_bits = 100;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
fs = 10; upsampled = upsample(bpsk_mod, fs);
pulse = ones(1, fs); % پالس مستطیلی
filtered = conv(upsampled, pulse, 'same');
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = filtered + sqrt(noise_var)*randn(size(filtered));
matched_output = conv(received, fliplr(pulse), 'same');

% رسم خروجی (قابلیت plot)
t = (0:length(matched_output)-1)/fs;
figure; plot(t, matched_output, 'b'); title('خروجی فیلتر تطبیقی برای BPSK');
xlabel('زمان (ثانیه)'); ylabel('دامنه'); grid on;