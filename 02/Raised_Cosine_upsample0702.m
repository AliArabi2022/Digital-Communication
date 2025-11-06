% شبیه‌سازی ۲: سیگنال با شکل‌دهی پالس
% Plot: سیگنال پایه‌باند با فیلتر.

% شبیه‌سازی ۲: سیگنال پایه‌باند با فیلتر
% Raised-Cosine

num_bits = 100;
bits = randi([0 1], num_bits, 1);
nrz_signal = 2*bits - 1;
fs = 10; % نمونه در هر سمبل
upsampled = upsample(nrz_signal, fs);
rc_filter = rcosdesign(0.5, 6, fs);
filtered_signal = conv(upsampled, rc_filter, 'same');

% رسم سیگنال (قابلیت plot)
t = (0:length(filtered_signal)-1)/fs;
figure; plot(t, filtered_signal, 'b'); title('سیگنال پایه‌باند با فیلتر Raised-Cosine');
xlabel('زمان (ثانیه)'); ylabel('دامنه'); grid on;