% مبحث ۲.۷: شکل‌دهی پالس
% تمرکز روی فیلترهای
% Nyquist و raised-cosine.
% Plot: پاسخ زمانی و فرکانسی فیلتر.


% شبیه‌سازی ۱: فیلتر Raised-Cosine
fs = 100; T = 1; % نرخ نمونه‌برداری و دوره سمبل
rolloff = 0.5; span = 6; % فاکتور rolloff و طول فیلتر
rc_filter = rcosdesign(rolloff, span, fs/T);

% رسم پاسخ زمانی و فرکانسی (قابلیت plot)
t = (-span*T/2:T/fs:span*T/2);
figure;
subplot(2,1,1); plot(t, rc_filter); title('پاسخ زمانی فیلتر Raised-Cosine');
xlabel('زمان (ثانیه)'); ylabel('دامنه'); grid on;
[H, f] = freqz(rc_filter, 1, 1024, fs);
subplot(2,1,2); plot(f, 20*log10(abs(H))); title('پاسخ فرکانسی فیلتر');
xlabel('فرکانس (Hz)'); ylabel('قدرت (dB)'); grid on;