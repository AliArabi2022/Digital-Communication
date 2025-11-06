% شبیه‌سازی ۱: اکولایزر خطی (Zero-Forcing) برای BPSK با ISI
% نمایش تفاوت سیگنال دریافتی و اکولایز شده + Constellation Diagram
clear all; close all;

% پارامترها
num_bits = 1e6; % تعداد بیت‌ها برای دقت بالا
bits = randi([0 1], num_bits, 1); % بیت‌های تصادفی
bpsk_mod = 2*bits - 1; % مدولاسیون BPSK: 0->+1, 1->-1
h = [0.6; 0.4]; % پاسخ ضربه کانال (ISI)
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);

% تولید سیگنال دریافتی
received = conv(bpsk_mod, h, 'same') + sqrt(noise_var)*randn(num_bits,1);

% دمودولاسیون بدون اکولایزر (برای مقایسه)
demod_no_eq = (received < 0);
ber_no_eq = sum(bits ~= demod_no_eq) / num_bits;

% اکولایزر خطی (Zero-Forcing)
% به‌جای مقیاس ساده، از معکوس کامل پاسخ ضربه استفاده می‌کنیم
h_inv = deconv([1 zeros(1, length(h)-1)], h); % معکوس پاسخ ضربه
equalized = conv(received, h_inv, 'same'); % اعمال اکولایزر
demod_eq = (equalized < 0);
ber_eq = sum(bits ~= demod_eq) / num_bits;

% رسم سیگنال دریافتی و اکولایز شده
t = 1:min(100, num_bits); % نمایش ۱۰۰ نمونه اول برای وضوح
figure;
subplot(2,1,1);
plot(t, received(t), 'b-', 'LineWidth', 1.5);
title('سیگنال دریافتی با ISI');
xlabel('نمونه'); ylabel('دامنه'); grid on;
ylim([-3 3]); % تنظیم محور y برای مقایسه بهتر
subplot(2,1,2);
plot(t, equalized(t), 'r-', 'LineWidth', 1.5);
title('سیگنال اکولایز شده (Zero-Forcing)');
xlabel('نمونه'); ylabel('دامنه'); grid on;
ylim([-3 3]);

% رسم Constellation Diagram برای نمایش اثر اکولایزر
figure;
subplot(1,2,1);
plot(received, zeros(num_bits,1), 'bo', 'MarkerSize', 5, 'DisplayName', 'دریافتی');
title('Constellation سیگنال دریافتی با ISI');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -1 1]);
legend('show');
subplot(1,2,2);
plot(equalized, zeros(num_bits,1), 'ro', 'MarkerSize', 5, 'DisplayName', 'اکولایز شده');
title('Constellation سیگنال اکولایز شده');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -1 1]);
legend('show');

% نمایش BER
disp(['BER بدون اکولایزر: ' num2str(ber_no_eq)]);
disp(['BER با اکولایزر خطی: ' num2str(ber_eq)]);