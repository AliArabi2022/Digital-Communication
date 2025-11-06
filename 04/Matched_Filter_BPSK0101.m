
%مبحث ۴.۱: گیرنده بهینه برای سیگنال‌های معلوم در نویز
% AWGN
% این بخش روی فیلتر تطبیقی و گیرنده همبستگی تمرکز دارد.

%%
% شبیه‌سازی ۱: فیلتر تطبیقی برای
% BPSK
% Plot: خروجی فیلتر تطبیقی و Constellation.


num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1; % مدولاسیون BPSK
fs = 10; Ts = 1; % نرخ نمونه‌برداری و دوره سمبل
upsampled = upsample(bpsk_mod, fs);
pulse = ones(1, fs); % پالس مستطیلی
transmitted = conv(upsampled, pulse, 'same');
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = transmitted + sqrt(noise_var)*randn(size(transmitted));
% فیلتر تطبیقی
matched_output = conv(received, fliplr(pulse), 'same');
% نمونه‌برداری در زمان‌های مناسب
samples = matched_output(fs:fs:end);
demodulated = (samples < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم خروجی فیلتر تطبیقی (قابلیت plot)
t = (0:length(matched_output)-1)/fs;
figure;
plot(t(1:100*fs), matched_output(1:100*fs), 'b-', 'LineWidth', 1.5);
title('خروجی فیلتر تطبیقی برای BPSK');
xlabel('زمان (ثانیه)'); ylabel('دامنه'); grid on;

% رسم Constellation
figure;
plot(samples, zeros(num_bits,1), 'ro', 'MarkerSize', 5);
title('Constellation برای BPSK (خروجی فیلتر تطبیقی)');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -1 1]);

disp(['BER با فیلتر تطبیقی: ' num2str(ber)]);