% 
% مبحث ۲.۵: مدولاسیون فرکانس دیجیتال
% (FSK)
% تمرکز روی
% FSK.

% شبیه‌سازی ۱: BFSK با نویز AWGN
clear all; close all;

% پارامترها
num_bits = 1000; % تعداد بیت‌ها
bits = randi([0 1], num_bits, 1); % تولید بیت‌های تصادفی
fs = 100; % نرخ نمونه‌برداری (نمونه در ثانیه)
Ts = 1; % دوره هر سمبل (ثانیه)
samples_per_symbol = fs * Ts; % تعداد نمونه‌ها در هر سمبل
t_symbol = (0:1/fs:Ts-1/fs); % بردار زمانی برای یک سمبل [1, 100]

% تولید سیگنال BFSK
f0 = 1; % فرکانس برای بیت 0 (Hz)
f1 = 2; % فرکانس برای بیت 1 (Hz)
bfsk_mod = zeros(num_bits * samples_per_symbol, 1); % سیگنال نهایی

for i = 1:num_bits
    % انتخاب فرکانس بر اساس بیت
    if bits(i) == 0
        freq = f0;
    else
        freq = f1;
    end
    % تولید سیگنال سینوسی برای سمبل فعلی
    start_idx = (i-1)*samples_per_symbol + 1;
    end_idx = i*samples_per_symbol;
    bfsk_mod(start_idx:end_idx) = cos(2*pi*freq*t_symbol');
end

% اضافه کردن نویز AWGN
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR); % واریانس نویز
noise = sqrt(noise_var) * randn(size(bfsk_mod));
received = bfsk_mod + noise;

% دمودولاسیون با استفاده از همبستگی
demodulated = zeros(num_bits, 1);
corr_output = zeros(num_bits, 2); % برای Constellation Diagram
for i = 1:num_bits
    start_idx = (i-1)*samples_per_symbol + 1;
    end_idx = i*samples_per_symbol;
    signal_segment = received(start_idx:end_idx);
    % اطمینان از تطابق ابعاد
    if length(signal_segment) == length(t_symbol)
        % همبستگی با فرکانس‌های f0 و f1
        corr_f0 = sum(signal_segment .* cos(2*pi*f0*t_symbol'));
        corr_f1 = sum(signal_segment .* cos(2*pi*f1*t_symbol'));
        corr_output(i, :) = [corr_f0, corr_f1]; % ذخیره برای Constellation
        demodulated(i) = double(corr_f1 > corr_f0); % تصمیم‌گیری
    else
        error('ابعاد signal_segment و t_symbol سازگار نیستند');
    end
end

% محاسبه نرخ خطای بیت (BER)
ber = sum(bits ~= demodulated) / num_bits;
disp(['BER برای BFSK: ' num2str(ber)]);

% رسم سیگنال BFSK (شکل موج)
t = (0:length(bfsk_mod)-1)/fs;
figure('Name', 'سیگنال BFSK');
plot(t(1:100*fs), bfsk_mod(1:100*fs), 'b-', 'LineWidth', 1.5);
title('سیگنال BFSK (100 سمبل اول)');
xlabel('زمان (ثانیه)');
ylabel('دامنه');
grid on;

% رسم سیگنال دریافتی با نویز
figure('Name', 'سیگنال دریافتی');
plot(t(1:100*fs), received(1:100*fs), 'r-', 'LineWidth', 1.5);
title(['سیگنال دریافتی BFSK با نویز (SNR=' num2str(SNR_dB) ' dB)']);
xlabel('زمان (ثانیه)');
ylabel('دامنه');
grid on;

% رسم Constellation Diagram (با استفاده از خروجی همبستگی)
figure('Name', 'Constellation Diagram');
plot(corr_output(bits==0,1), corr_output(bits==0,2), 'ro', 'MarkerSize', 5, 'DisplayName', 'بیت 0');
hold on;
plot(corr_output(bits==1,1), corr_output(bits==1,2), 'bo', 'MarkerSize', 5, 'DisplayName', 'بیت 1');
title('Constellation Diagram برای BFSK (خروجی همبستگی)');
xlabel('همبستگی با f0');
ylabel('همبستگی با f1');
legend('show');
grid on;
axis equal;

% رسم طیف فرکانسی سیگنال BFSK
[psd, f] = pwelch(bfsk_mod, [], [], [], fs, 'centered');
figure('Name', 'طیف فرکانسی');
plot(f, 10*log10(psd), 'b-', 'LineWidth', 1.5);
title('طیف توان سیگنال BFSK');
xlabel('فرکانس (Hz)');
ylabel('قدرت (dB)');
grid on;