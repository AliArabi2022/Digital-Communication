clc;
close all;
clear all;




%  شبیه‌سازی ۲: سیستم
% BPSK 
% با نویز
% AWGN (با خطای تصادفی)
% مشابه
% BPSKwithoutNoise
% اما نویز اضافه می‌شود تا نقش کانال و تشخیص را نشان دهد.
%  Plot: 
% سیگنال دریافتی با نویز و
% histogram نویز.

%%
% تولید بیت‌های تصادفی
num_bits = 1000;
bits = randi([0 1], num_bits, 1);

% مدولاسیون BPSK
modulated = 2*bits - 1;% بیت 0 -> +1، بیت 1 -> -1

% اضافه کردن نویز AWGN با SNR=10 dB
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1 / (2 * SNR);  % واریانس نویز
noise = sqrt(noise_var) * randn(num_bits, 1);
received = modulated + noise;

% دمودولاسیون
demodulated = (received < 0);

% محاسبه BER
errors = sum(bits ~= demodulated);
ber = errors / num_bits;

% رسم سیگنال دریافتی با نویز (قابلیت plot: نمایش اثر نویز)
t = 1:length(received);
figure(1);
plot(t, demodulated, 'r-', 'LineWidth', 1.5);
hold on
plot(t, modulated, 'b-', 'LineWidth', 1.5);

title(['سیگنال دریافتی با نویز (SNR = ' num2str(SNR_dB) ' dB)']);
xlabel('زمان (نمونه)');
ylabel('آمپلیتود');
ylim([-2 2])
grid on;
legend;


% رسم هیستوگرام نویز (قابلیت plot: توزیع نویز)
figure(2);
histogram(noise, 20, 'Normalization', 'pdf');
title('توزیع نویز AWGN');
xlabel('مقدار نویز');
ylabel('چگالی احتمال');
grid on;

disp(['BER با نویز: ' num2str(ber)]);  % خروجی: حدود 0.03