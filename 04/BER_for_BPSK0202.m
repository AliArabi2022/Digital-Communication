% شبیه‌سازی ۱: مقایسه BER نظری و عملی برای BPSK
clear; clc;
%% شبیه‌سازی هوشمند BER برای BPSK - با تعداد بیت پویا
clear; clc; close all;

SNR_dB_vec = 0:1:20;
ber_sim = zeros(size(SNR_dB_vec));
ber_theory = zeros(size(SNR_dB_vec));

% تنظیمات
min_errors_desired = 100;    % حداقل خطاهای مورد انتظار
max_bits = 1e8;              % حداکثر بیت قابل شبیه‌سازی
min_bits = 1e5;              % حداقل بیت (برای SNR پایین)

fprintf('شروع شبیه‌سازی BER برای BPSK...\n');
tic;

% اختیاری: استفاده از parfor (اگر Parallel Computing Toolbox داری)
% parfor i = 1:length(SNR_dB_vec)
for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    
    % محاسبه BER نظری
    ber_theory(i) = qfunc(sqrt(2*SNR));
    
    % تخمین اولیه تعداد بیت بر اساس حداقل خطاهای مورد انتظار
    ber_est = max(ber_theory(i), 1e-10);  % جلوگیری از تقسیم بر صفر
    num_bits = ceil(min_errors_desired / ber_est);
    
    % محدود کردن تعداد بیت
    num_bits = max(min_bits, min(num_bits, max_bits));
    
    % تولید بیت‌های تصادفی
    bits = randi([0 1], num_bits, 1);
    bpsk_mod = 2*bits - 1;  % 0 -> -1, 1 -> +1
    
    % نویز AWGN
    noise_var = 1/(2*SNR);
    noise = sqrt(noise_var) * randn(num_bits, 1);
    received = bpsk_mod + noise;
    
    % دمدولاسیون
    demodulated = (received > 0);
    
    % محاسبه BER شبیه‌سازی
    errors = sum(bits ~= demodulated);
    ber_sim(i) = errors / num_bits;
    
    % نمایش پیشرفت
    fprintf('SNR = %2d dB | بیت‌ها: %8d | خطا: %5d | BER: %.2e\n', ...
            SNR_dB, num_bits, errors, ber_sim(i));
end

elapsed = toc;
fprintf('شبیه‌سازی در %.1f ثانیه به پایان رسید.\n', elapsed);

%% رسم نمودار حرفه‌ای
figure('Color', 'white', 'Position', [100, 100, 800, 600]);
semilogy(SNR_dB_vec, ber_sim, 'bo-', 'MarkerFaceColor', 'b', 'LineWidth', 1.5, 'DisplayName', 'شبیه‌سازی');
hold on;
semilogy(SNR_dB_vec, ber_theory, 'r--', 'LineWidth', 2, 'DisplayName', 'نظری');

% اضافه کردن نقاط با حداقل BER قابل مشاهده (اگر خطا صفر بود)
zero_ber_idx = (ber_sim == 0);
if any(zero_ber_idx)
    semilogy(SNR_dB_vec(zero_ber_idx), 1./max_bits, 'kv', ...
             'MarkerFaceColor', 'k', 'MarkerSize', 8, 'DisplayName', 'بدون خطا (حداقل قابل مشاهده)');
end

xlabel('SNR (dB)', 'FontSize', 12);
ylabel('احتمال خطای بیت (BER)', 'FontSize', 12);
title('مقایسه BER نظری و شبیه‌سازی برای مدولاسیون BPSK', 'FontSize', 14);
legend('Location', 'southwest', 'FontSize', 11);
grid on; set(gca, 'YMinorGrid', 'off');
xlim([0 20]); ylim([1e-8 1]);

% اضافه کردن متن توضیحی
text(1, 1e-1, sprintf('حداکثر بیت: %.0e\nحداقل خطا: %d', max_bits, min_errors_desired), ...
     'FontSize', 9, 'BackgroundColor', 'white', 'EdgeColor', 'black');