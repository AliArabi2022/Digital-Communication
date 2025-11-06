% 
% مبحث ۱.۳: مدل ریاضی سیستم‌های ارتباطی
% این مبحث مدل‌های ریاضی مثل
% y = x + n 
% را توصیف می‌کند
%  شبیه‌سازی‌ها مدل ساده را پیاده می‌کنند
% (plot
% ندارد، چون فرمول پایه است؛
% توضیح: مدل
% y(t) = s(t) + n(t) 
% جایی که
% s(t) 
% سیگنال مدوله و
% n(t)
% نویز گوسی است
% شبیه‌سازی ۱ و ۲: از شبیه‌سازی‌های قبلی
% (BPSK با نویز)
% استفاده می‌شود،
% زیرا مستقیماً مدل ریاضی را پیاده می‌کند

% شبیه‌سازی اضافی برای مدل ریاضی: autocorrelation سیگنال
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
modulated = 2*bits - 1;
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1 / (2 * SNR);
noise = sqrt(noise_var) * randn(num_bits, 1);
received = modulated + noise;

% محاسبه autocorrelation (قابلیت plot: ویژگی‌های طیفی)
[acf, lags] = xcorr(received, 'normalized');

figure;
plot(lags, acf);
title('تابع autocorrelation سیگنال دریافتی');
xlabel('تاخیر (lag)');
ylabel('مقدار نرمال‌شده');
grid on;