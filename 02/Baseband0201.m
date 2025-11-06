
% مبحث ۲.۲: سیگنال‌های دیجیتاله‌باندپایه
% این بخش به سیگنال‌های باند پاید و شکل‌دهی پالس
% (مثل NRZ، RZ)
% می‌پردازد.
% Plot: سیگنال
% NRZ 
% و طیف توان آن.

% شبیه‌سازی ۱: سیگنال پایه‌باند NRZ

num_bits = 100;
bits = randi([0 1], num_bits, 1);
nrz_signal = 2*bits - 1; % NRZ: 0->-1, 1->+1

% رسم سیگنال (قابلیت plot: شکل موج)
t = 1:num_bits;
figure;
stairs(t, nrz_signal, 'b'); title('سیگنال NRZ');
xlabel('نمونه'); ylabel('دامنه'); grid on;

% رسم طیف توان (Power Spectral Density)
[psd, f] = pwelch(nrz_signal, [], [], [], 1, 'centered');
figure;
plot(f, 10*log10(psd), 'r'); title('طیف توان سیگنال NRZ');
xlabel('فرکانس نرمال‌شده'); ylabel('قدرت (dB)'); grid on;