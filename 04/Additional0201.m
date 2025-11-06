% شبیه‌سازی کامل: مقایسه
% BER 
% نظری و عملی برای مدولاسیون‌های دیجیتال در
% AWGN
% پوشش مبحث ۲.۹ (احتمال خطا) و ۴.۲ (گیرنده‌های بهینه)


clear all; close all;

% پارامترها
SNR_dB_vec = 0:2:20; % بردار SNR
num_symbols = 50000; % تعداد سمبل‌ها برای دقت بیشتر
ber_sim_bpsk = zeros(size(SNR_dB_vec));
ber_theory_bpsk = zeros(size(SNR_dB_vec));
ber_sim_qpsk = zeros(size(SNR_dB_vec));
ber_theory_qpsk = zeros(size(SNR_dB_vec));
ber_sim_fsk_coh = zeros(size(SNR_dB_vec)); % BFSK همزمان
ber_theory_fsk_coh = zeros(size(SNR_dB_vec));
ber_sim_fsk_noncoh = zeros(size(SNR_dB_vec)); % BFSK غیرهمزمان
ber_theory_fsk_noncoh = zeros(size(SNR_dB_vec));
ber_sim_16qam = zeros(size(SNR_dB_vec)); % 16-QAM
ber_theory_16qam = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR_linear = 10^(SNR_dB/10); % SNR خطی
    noise_var = 1 / (2 * SNR_linear); % واریانس نویز (برای بخش‌های I و Q)
    
    % ۱. BPSK
    bits_bpsk = randi([0 1], num_symbols, 1);
    bpsk_mod = 2 * bits_bpsk - 1; % مدولاسیون BPSK
    received_bpsk = bpsk_mod + sqrt(noise_var) * randn(num_symbols, 1);
    demod_bpsk = (received_bpsk > 0);
    ber_sim_bpsk(i) = sum(bits_bpsk ~= demod_bpsk) / num_symbols;
    ber_theory_bpsk(i) = qfunc(sqrt(2 * SNR_linear)); % BER نظری: Q(sqrt(2 Eb/N0))
    
    % ۲. QPSK
    data_qpsk = randi([0 3], num_symbols, 1); % 2 بیت در سمبل
    qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));
    received_qpsk = qpsk_mod + sqrt(noise_var) * (randn(num_symbols, 1) + 1i*randn(num_symbols, 1));
    % دمودولاسیون (تصمیم‌گیری بهینه)
    demod_qpsk = zeros(num_symbols, 1);
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) > 0) = 0;
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) < 0) = 1;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) > 0) = 2;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) < 0) = 3;
    ser_qpsk = sum(data_qpsk ~= demod_qpsk) / num_symbols; % SER
    ber_sim_qpsk(i) = ser_qpsk / 2; % تقریب BER = SER / 2 برای Gray coding
    ber_theory_qpsk(i) = qfunc(sqrt(2 * SNR_linear)); % BER نظری QPSK (معادل BPSK)
    
    % ۳. BFSK همزمان (Coherent)
    bits_fsk = randi([0 1], num_symbols, 1);
    % تولید سیگنال ساده (پایه‌باند معادل)
    fsk_mod_coh = 2 * bits_fsk - 1; % معادل FSK با دو سیگنال متعامد
    received_fsk_coh = fsk_mod_coh + sqrt(noise_var / 2) * randn(num_symbols, 1); % SNR تنظیم‌شده
    demod_fsk_coh = (received_fsk_coh > 0);
    ber_sim_fsk_coh(i) = sum(bits_fsk ~= demod_fsk_coh) / num_symbols;
    ber_theory_fsk_coh(i) = qfunc(sqrt(SNR_linear)); % BER نظری: Q(sqrt(Eb/N0))
    
    % ۴. BFSK غیرهمزمان (Non-Coherent)
    % برای سادگی، از مدل پایه‌باند استفاده می‌کنیم (تقریب)
    envelope_f0 = abs(received_fsk_coh + sqrt(noise_var / 2) * randn(num_symbols, 1)); % envelope برای f0
    envelope_f1 = abs(received_fsk_coh + sqrt(noise_var / 2) * randn(num_symbols, 1)); % envelope برای f1 (تقریب)
    demod_fsk_noncoh = envelope_f1 < envelope_f0;
    ber_sim_fsk_noncoh(i) = sum(bits_fsk ~= demod_fsk_noncoh) / num_symbols;
    ber_theory_fsk_noncoh(i) = 0.5 * exp(-0.5 * SNR_linear); % BER نظری: (1/2) exp(-Eb/(2 N0))
    
    % ۵. 16-QAM
    data_16qam = randi([0 15], num_symbols, 1); % 4 بیت در سمبل
    qam_mod = qammod(data_16qam, 16, 'UnitAveragePower', true); % استفاده از toolbox
    received_16qam = qam_mod + sqrt(noise_var) * (randn(num_symbols, 1) + 1i*randn(num_symbols, 1));
    demod_16qam = qamdemod(received_16qam, 16, 'UnitAveragePower', true);
    ser_16qam = sum(data_16qam ~= demod_16qam) / num_symbols;
    ber_sim_16qam(i) = (4/4) * ser_16qam / log2(16); % تقریب BER = SER / M برای M-QAM
    ber_theory_16qam(i) = (3/2) * qfunc(sqrt(2 * SNR_linear / 10)); % تقریب BER برای 16-QAM
end

% رسم مقایسه BER نظری و عملی (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_sim_bpsk, 'b-o', 'LineWidth', 2, 'DisplayName', 'BPSK شبیه‌سازی');
hold on;
semilogy(SNR_dB_vec, ber_theory_bpsk, 'b--', 'LineWidth', 2, 'DisplayName', 'BPSK نظری');
semilogy(SNR_dB_vec, ber_sim_qpsk, 'r-s', 'LineWidth', 2, 'DisplayName', 'QPSK شبیه‌سازی');
semilogy(SNR_dB_vec, ber_theory_qpsk, 'r--', 'LineWidth', 2, 'DisplayName', 'QPSK نظری');
semilogy(SNR_dB_vec, ber_sim_fsk_coh, 'g-^', 'LineWidth', 2, 'DisplayName', 'BFSK همزمان شبیه‌سازی');
semilogy(SNR_dB_vec, ber_theory_fsk_coh, 'g--', 'LineWidth', 2, 'DisplayName', 'BFSK همزمان نظری');
semilogy(SNR_dB_vec, ber_sim_fsk_noncoh, 'm-v', 'LineWidth', 2, 'DisplayName', 'BFSK غیرهمزمان شبیه‌سازی');
semilogy(SNR_dB_vec, ber_theory_fsk_noncoh, 'm--', 'LineWidth', 2, 'DisplayName', 'BFSK غیرهمزمان نظری');
semilogy(SNR_dB_vec, ber_sim_16qam, 'k-*', 'LineWidth', 2, 'DisplayName', '16-QAM شبیه‌سازی');
semilogy(SNR_dB_vec, ber_theory_16qam, 'k--', 'LineWidth', 2, 'DisplayName', '16-QAM نظری');

title('مقایسه BER نظری و عملی برای مدولاسیون‌های دیجیتال در AWGN');
xlabel('SNR (dB)');
ylabel('BER');
legend('show', 'Location', 'southwest');
grid on;
axis([0 20 1e-6 1]);