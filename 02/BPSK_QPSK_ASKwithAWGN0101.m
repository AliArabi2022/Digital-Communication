% 
% مبحث ۲.۱: مقدمه‌ای بر مدولاسیون دیجیتال
% این بخش مفاهیم کلی مدولاسیون
% (ASK، PSK، FSK، QAM) 
% وانتقال داده در کانال را معرفی می‌کند.
% شبیه‌سازی‌ها یک مرور کلی ارائه می‌دهند.
% شبیه‌سازی ۱: مقایسه سیگنال‌های
% BPSK، QPSK و ASK
% در یک کانال
% AWGN
% Plot: Constellation diagram
% برای سه نوع مدولاسیون.




clc; close all; clear all;
% شبیه‌سازی ۱: مقایسه مدولاسیون‌های BPSK، QPSK و ASK
num_symbols = 1000;
data = randi([0 1], num_symbols, 1); % داده باینری

% BPSK
bpsk_mod = 2*data - 1; % 0->+1, 1->-1

% QPSK
data_qpsk = randi([0 3], num_symbols, 1); % داده 4 حالته
qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));

% ASK (4-ASK)
data_ask = randi([0 3], num_symbols, 1); % داده 4 حالته
ask_mod = data_ask / 3; % مقادیر نرمال‌شده: 0, 1/3, 2/3, 1

% اضافه کردن نویز AWGN
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
bpsk_rx = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1);
qpsk_rx = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
ask_rx = ask_mod + sqrt(noise_var)*randn(num_symbols,1);

% رسم Constellation (قابلیت plot: نمایش نقاط مدولاسیون)
figure;
subplot(1,3,1); plot(bpsk_rx, 'ro'); title('BPSK Constellation');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);
subplot(1,3,2); plot(real(qpsk_rx), imag(qpsk_rx), 'bo'); title('QPSK Constellation');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);
subplot(1,3,3); plot(ask_rx, zeros(num_symbols,1), 'go'); title('4-ASK Constellation');
xlabel('دامنه'); ylabel('صفر'); grid on; axis([0 1.5 -1 1]);