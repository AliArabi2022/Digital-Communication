% مبحث ۳.۸: کانال‌های حافظه‌دار
% تمرکز روی کانال‌های با
% ISI.
% Plot: سیگنال دریافتی و
% Constellation.


% شبیه‌سازی ۱: کانال حافظه‌دار با
% ISI

num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
h = [0.6; 0.4]; % پاسخ ضربه کانال
received = conv(bpsk_mod, h, 'same') + sqrt(0.01)*randn(num_bits,1);
demodulated = (received < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم سیگنال دریافتی (قابلیت plot)
t = 1:num_bits;
figure;
plot(t, received, 'b-', 'LineWidth', 1.5);
title('سیگنال دریافتی در کانال حافظه‌دار');
xlabel('نمونه'); ylabel('دامنه'); grid on;

% رسم Constellation
figure;
plot(received, zeros(num_bits,1), 'ro', 'MarkerSize', 5);
title('Constellation برای BPSK در کانال حافظه‌دار');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -1 1]);

disp(['BER در کانال حافظه‌دار: ' num2str(ber)]);


