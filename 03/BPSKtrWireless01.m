
clc;
close all;
clear all;

% شبیه‌سازی ۱: انتقال
% BPSK
% در کانال بی‌سیم ساده
% Plot: سیگنال دریافتی و Constellation Diagram.
num_bits = 1000;
bits = randi([0 1], num_bits, 1); % بیت‌های تصادفی
bpsk_mod = 2*bits - 1; % مدولاسیون BPSK: 0->+1, 1->-1
% مدل کانال: تضعیف ساده + نویز AWGN
alpha = 0.8; % ضریب تضعیف
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = alpha * bpsk_mod + sqrt(noise_var)*randn(num_bits,1);

% دمودولاسیون
demodulated = (received < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم سیگنال دریافتی (قابلیت plot)
t = 1:num_bits;
figure;
plot(t, received, 'b-', 'LineWidth', 1.5);
title(['سیگنال دریافتی در کانال بی‌سیم (SNR=' num2str(SNR_dB) ' dB)']);
xlabel('نمونه');
ylabel('دامنه');
grid on;

% رسم Constellation Diagram
figure;
plot(received, zeros(num_bits,1), 'ro', 'MarkerSize', 5);
title('Constellation Diagram برای BPSK در کانال بی‌سیم');
xlabel('بخش حقیقی');
ylabel('بخش موهومی');
grid on; axis([-2 2 -1 1]);

disp(['BER: ' num2str(ber)]);

%%

% شبیه‌سازی ۲: اثر تضعیف در کانال بی‌سیم

alpha_vec = 0.1:0.1:1; % ضرایب تضعیف
ber_vec = zeros(size(alpha_vec));

for i = 1:length(alpha_vec)
    alpha = alpha_vec(i);
    received = alpha * bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    demodulated = (received < 0);
    ber_vec(i) = sum(bits ~= demodulated) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
plot(alpha_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('نرخ خطای بیت در مقابل ضریب تضعیف');
xlabel('ضریب تضعیف (alpha)');
ylabel('BER');
grid on;