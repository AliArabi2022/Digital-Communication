% 
% مبحث ۳.۵: کانال‌های چندمسیری
% تمرکز روی اثرات چندمسیری.
% شبیه‌سازی ۱:
% BPSK
% در کانال چندمسیری
% Plot: سیگنال دریافتی و Constellation.




clc;
clear all;
close all;

% شبیه‌سازی ۱: BPSK در کانال چندمسیری
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
% مدل چندمسیری: دو مسیر با تاخیر و تضعیف
h = [0.7; 0.3*exp(1i*pi/4)]; % ضرایب مسیر
received = zeros(num_bits,1);
for i = 2:num_bits
    received(i) = h(1)*bpsk_mod(i) + h(2)*bpsk_mod(i-1);
end
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = received + sqrt(noise_var)*randn(num_bits,1);
demodulated = (received < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم سیگنال دریافتی (قابلیت plot)
t = 1:num_bits;
figure;
plot(t, received, 'b-', 'LineWidth', 1.5);
title('سیگنال دریافتی در کانال چندمسیری');
xlabel('نمونه'); ylabel('دامنه'); grid on;

% رسم Constellation
figure;
plot(received, zeros(num_bits,1), 'ro', 'MarkerSize', 5);
title('Constellation برای BPSK در کانال چندمسیری');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -1 1]);
disp(['BER در کانال چندمسیری: ' num2str(ber)]);

%%
% شبیه‌سازی ۲: اثر تعداد مسیرها

num_paths_vec = 1:5;
ber_vec = zeros(size(num_paths_vec));

for p = 1:length(num_paths_vec)
    num_paths = num_paths_vec(p);
    h = randn(num_paths,1)/sqrt(num_paths); % ضرایب مسیر نرمال‌شده
    received = zeros(num_bits,1);
    for i = num_paths:num_bits
        for j = 1:num_paths
            received(i) = received(i) + h(j)*bpsk_mod(i-j+1);
        end
    end
    received = received + sqrt(noise_var)*randn(num_bits,1);
    demodulated = (received < 0);
    ber_vec(p) = sum(bits ~= demodulated) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
plot(num_paths_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('نرخ خطای بیت در مقابل تعداد مسیرها');
xlabel('تعداد مسیرها'); ylabel('BER'); grid on;