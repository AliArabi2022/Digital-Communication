% شبیه‌سازی اکولایزر خطی (Zero-Forcing) برای BPSK با ISI
% مقایسه BER با و بدون اکولایزر + Constellation Diagram
clear all; close all;

% پارامترها
num_bits = 1e6; % تعداد بیت‌ها برای دقت بالا
bits = randi([0 1], num_bits, 1); % بیت‌های تصادفی
bpsk_mod = 2*bits - 1; % مدولاسیون BPSK: 0->+1, 1->-1
h = [0.5; 0.3; 0.2]; % پاسخ ضربه کانال (ISI قوی‌تر)
SNR_dB_vec = 0:2:20; % بردار SNR
ber_no_eq = zeros(size(SNR_dB_vec));
ber_eq = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    
    % سیگنال دریافتی
    received = conv(bpsk_mod, h, 'same') + sqrt(noise_var)*randn(num_bits,1);
    
    % دمودولاسیون بدون اکولایزر
    demod_no_eq = (received < 0);
    ber_no_eq(i) = sum(bits ~= demod_no_eq) / num_bits;
    
    % اکولایزر Zero-Forcing (حوزه فرکانس برای پایداری)
    h_padded = [h; zeros(num_bits-length(h),1)]; % پد کردن h
    H = fft(h_padded); % تبدیل فوریه پاسخ ضربه
    H_inv = 1./H; % معکوس در حوزه فرکانس
    H_inv(abs(H) < 1e-3) = 0; % جلوگیری از تقویت نویز در فرکانس‌های ضعیف
    received_fft = fft(received);
    equalized_fft = received_fft .* H_inv;
    equalized = real(ifft(equalized_fft)); % بازگشت به حوزه زمان
    equalized = equalized(1:num_bits); % کوتاه کردن به اندازه اصلی
    
    % دمودولاسیون با اکولایزر
    demod_eq = (equalized < 0);
    ber_eq(i) = sum(bits ~= demod_eq) / num_bits;
    
    % ذخیره سیگنال‌ها برای SNR=10 dB جهت رسم Constellation
    if SNR_dB == 10
        received_10dB = received;
        equalized_10dB = equalized;
    end
end

% رسم BER در مقابل SNR
figure;
semilogy(SNR_dB_vec, ber_no_eq, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'بدون اکولایزر');
hold on;
semilogy(SNR_dB_vec, ber_eq, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'با اکولایزر ZF');
title('مقایسه BER با و بدون اکولایزر برای BPSK با ISI');
xlabel('SNR (dB)'); ylabel('BER');
legend('show'); grid on;
xlim([0 20]); ylim([1e-6 1]);

% رسم Constellation Diagram برای SNR=10 dB
figure;
subplot(1,2,1);
plot(received_10dB, zeros(num_bits,1), 'bo', 'MarkerSize', 5, 'DisplayName', 'دریافتی');
title('Constellation سیگنال دریافتی با ISI (SNR=10 dB)');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -1 1]);
legend('show');
subplot(1,2,2);
plot(equalized_10dB, zeros(num_bits,1), 'ro', 'MarkerSize', 5, 'DisplayName', 'اکولایز شده');
title('Constellation سیگنال اکولایز شده (SNR=10 dB)');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -1 1]);
legend('show');

% نمایش BER در SNR=10 dB
disp(['BER بدون اکولایزر (SNR=10 dB): ' num2str(ber_no_eq(find(SNR_dB_vec==10)))]);
disp(['BER با اکولایزر ZF (SNR=10 dB): ' num2str(ber_eq(find(SNR_dB_vec==10)))]);