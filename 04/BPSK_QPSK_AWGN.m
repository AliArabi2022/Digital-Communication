% شبیه‌سازی کامل‌تر برای مبحث ۴.۲: احتمال خطا برای گیرنده‌های بهینه
% این شبیه‌سازی کل مبحث را پوشش می‌دهد: مقایسه BER عملی و نظری برای BPSK و QPSK در کانال AWGN با گیرنده بهینه
% برای BPSK: BER نظری = Q(sqrt(2*SNR)) جایی که SNR = Eb/N0
% برای QPSK: BER نظری = Q(sqrt(SNR)) جایی که SNR = Es/N0 = 2*Eb/N0 (تقریبی برای بیت)
% افزایش تعداد سمبل‌ها برای دقت بیشتر (کاهش واریانس شبیه‌سازی)
clear all; close all;

SNR_dB_vec = 0:2:20; % بردار SNR (dB)
num_symbols = 1e6; % تعداد سمبل‌ها/بیت‌ها برای دقت بالا (کاهش خطای تصادفی)
ber_bpsk_sim = zeros(size(SNR_dB_vec));
ber_bpsk_theory = zeros(size(SNR_dB_vec));
ber_qpsk_sim = zeros(size(SNR_dB_vec));
ber_qpsk_theory = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR_lin = 10^(SNR_dB/10); % SNR خطی (Es/N0 برای QPSK، Eb/N0 برای BPSK)
    noise_var = 1/(2*SNR_lin); % واریانس نویز
    
    % --- BPSK ---
    bits_bpsk = randi([0 1], num_symbols, 1); % بیت‌های تصادفی
    bpsk_mod = 2*bits_bpsk - 1; % مدولاسیون BPSK: 0->+1, 1->-1
    received_bpsk = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1); % اضافه کردن نویز AWGN
    demod_bpsk = (received_bpsk < 0); % دمودولاسیون بهینه (آستانه صفر)
    ber_bpsk_sim(i) = sum(bits_bpsk ~= demod_bpsk) / num_symbols; % BER عملی
    ber_bpsk_theory(i) = qfunc(sqrt(2*SNR_lin)); % BER نظری برای BPSK (Q(sqrt(2*Eb/N0)))
    
    % --- QPSK ---
    data_qpsk = randi([0 3], num_symbols, 1); % داده‌های 4 حالته (2 بیت در هر سمبل)
    qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1)); % مدولاسیون QPSK
    received_qpsk = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1)); % اضافه کردن نویز AWGN
    demod_qpsk = zeros(num_symbols,1); % دمودولاسیون بهینه (تصمیم‌گیری بر اساس ربع‌ها)
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) > 0) = 0;
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) < 0) = 1;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) > 0) = 2;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) < 0) = 3;
    ber_qpsk_sim(i) = sum(data_qpsk ~= demod_qpsk) / num_symbols; % BER عملی (برای سمبل‌ها، تقریبی برای بیت)
    ber_qpsk_theory(i) = qfunc(sqrt(SNR_lin)); % BER نظری تقریبی برای QPSK (Q(sqrt(Es/N0)) برای هر بیت)
end

% رسم BER برای BPSK و QPSK (شبیه‌سازی و نظری) - پوشش کامل مبحث با مقایسه
figure;
semilogy(SNR_dB_vec, ber_bpsk_sim, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'BPSK شبیه‌سازی');
hold on;
semilogy(SNR_dB_vec, ber_bpsk_theory, 'b--', 'LineWidth', 1.5, 'DisplayName', 'BPSK نظری');
semilogy(SNR_dB_vec, ber_qpsk_sim, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'QPSK شبیه‌سازی');
semilogy(SNR_dB_vec, ber_qpsk_theory, 'r--', 'LineWidth', 1.5, 'DisplayName', 'QPSK نظری');
title('مقایسه BER عملی و نظری برای گیرنده‌های بهینه BPSK و QPSK در کانال AWGN');
xlabel('SNR (dB)');
ylabel('BER');
legend('show');
grid on;
xlim([0 20]);
ylim([1e-6 1]);