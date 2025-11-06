% شبیه‌سازی ۱: اکولایزر خطی برای BPSK با ISI
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
h = [0.6; 0.4]; % پاسخ ضربه کانال
received = conv(bpsk_mod, h, 'same');
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = received + sqrt(noise_var)*randn(num_bits,1);
% اکولایزر خطی (Zero-Forcing)
h_inv = 1./h(1); % ساده‌سازی
equalized = received * h_inv;
demodulated = (equalized < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم سیگنال دریافتی و اکولایز شده (قابلیت plot)
t = 1:num_bits;
figure;
subplot(2,1,1); plot(t, received, 'b-', 'LineWidth', 1.5);
title('سیگنال دریافتی با ISI'); xlabel('نمونه'); ylabel('دامنه'); grid on;
subplot(2,1,2); plot(t, equalized, 'r-', 'LineWidth', 1.5);
title('سیگنال اکولایز شده'); xlabel('نمونه'); ylabel('دامنه'); grid on;

disp(['BER با اکولایزر خطی: ' num2str(ber)]);