% شبیه‌سازی ۲: سیگنال‌های مدوله‌شده در حوزه زمان
% Plot: شکل موج سیگنال‌های
% BPSK، QPSK و ASK.

clc; close all;clear all;
% شبیه‌سازی ۲: نمایش سیگنال‌های مدوله‌شده در حوزه زمان
num_symbols = 100;
data = randi([0 1], num_symbols, 1);
data_qpsk = randi([0 3], num_symbols, 1);
data_ask = randi([0 3], num_symbols, 1);

% تولید سیگنال‌ها
bpsk_mod = 2*data - 1;
qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));
ask_mod = data_ask / 3;

% رسم سیگنال‌ها (قابلیت plot: شکل موج)
t = 1:num_symbols;
figure;
subplot(3,1,1); stairs(t, bpsk_mod, 'b'); title('سیگنال BPSK');
xlabel('نمونه'); ylabel('دامنه'); grid on;
subplot(3,1,2); stairs(t, qpsk_mod, 'r'); title('سیگنال QPSK (دامنه)');
xlabel('نمونه'); ylabel('دامنه'); grid on;
subplot(3,1,3); stairs(t, ask_mod, 'g'); title('سیگنال 4-ASK');
xlabel('نمونه'); ylabel('دامنه'); grid on;