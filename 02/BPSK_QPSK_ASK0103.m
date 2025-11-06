% شبیه‌سازی ۱: نمایش Constellation Diagram برای BPSK، QPSK و 4-ASK
% تعداد سمبل‌ها
num_symbols = 1000;

% تولید داده‌های تصادفی
data = randi([0 1], num_symbols, 1); % داده باینری برای BPSK
data_qpsk = randi([0 3], num_symbols, 1); % داده 4 حالته برای QPSK
data_ask = randi([0 3], num_symbols, 1); % داده 4 حالته برای 4-ASK

% مدولاسیون BPSK
bpsk_mod = 2*data - 1; % 0->+1, 1->-1

% مدولاسیون QPSK
qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));

% مدولاسیون 4-ASK
ask_mod = data_ask / 3; % مقادیر نرمال‌شده: 0, 1/3, 2/3, 1

% اضافه کردن نویز AWGN
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
bpsk_rx = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1);
qpsk_rx = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
ask_rx = ask_mod + sqrt(noise_var)*randn(num_symbols,1);

% رسم Constellation برای سیگنال‌های اصلی (بدون نویز)
figure('Name', 'Constellation بدون نویز');
% BPSK
subplot(2,3,1); 
plot(bpsk_mod, zeros(num_symbols,1), 'ro', 'MarkerSize', 5); 
title('BPSK Constellation (بدون نویز)'); 
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); 
grid on; axis([-2 2 -1 1]);

% QPSK
subplot(2,3,2); 
plot(real(qpsk_mod), imag(qpsk_mod), 'bo', 'MarkerSize', 5); 
title('QPSK Constellation (بدون نویز)'); 
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); 
grid on; axis([-2 2 -2 2]);

% 4-ASK
subplot(2,3,3); 
plot(ask_mod, zeros(num_symbols,1), 'go', 'MarkerSize', 5); 
title('4-ASK Constellation (بدون نویز)'); 
xlabel('دامنه'); ylabel('صفر'); 
grid on; axis([-0.5 1.5 -1 1]);

% رسم Constellation برای سیگنال‌های دریافتی (با نویز)
figure('Name', 'Constellation با نویز');
% BPSK
subplot(2,3,1); 
plot(bpsk_rx, zeros(num_symbols,1), 'ro', 'MarkerSize', 5); 
title(['BPSK Constellation (SNR=' num2str(SNR_dB) ' dB)']); 
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); 
grid on; axis([-2 2 -1 1]);

% QPSK
subplot(2,3,2); 
plot(real(qpsk_rx), imag(qpsk_rx), 'bo', 'MarkerSize', 5); 
title(['QPSK Constellation (SNR=' num2str(SNR_dB) ' dB)']); 
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); 
grid on; axis([-2 2 -2 2]);

% 4-ASK
subplot(2,3,3); 
plot(ask_rx, zeros(num_symbols,1), 'go', 'MarkerSize', 5); 
title(['4-ASK Constellation (SNR=' num2str(SNR_dB) ' dB)']); 
xlabel('دامنه'); ylabel('صفر'); 
grid on; axis([-0.5 1.5 -1 1]);