% شبیه‌سازی درست: BPSK و QPSK با Eb/N0 یکسان
clear; close all;
% شبیه‌سازی درست QPSK و BPSK با محاسبه دقیق BER
clear; close all; clc;
SNR_dB_vec = 0:2:20; % بردار SNR (dB)
num_symbols = 1e6; % تعداد سمبل‌ها/بیت‌ها برای دقت بالا
ber_bpsk_sim = zeros(size(SNR_dB_vec));
ber_bpsk_theory = zeros(size(SNR_dB_vec));
ber_qpsk_sim = zeros(size(SNR_dB_vec));
ber_qpsk_theory = zeros(size(SNR_dB_vec));
ber_bfsk_sim = zeros(size(SNR_dB_vec));
ber_bfsk_theory = zeros(size(SNR_dB_vec));
fs = 100; Ts = 1; samples_per_symbol = fs * Ts;
t_symbol = (0:1/fs:Ts-1/fs)';

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR_lin = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR_lin);
    
    % --- BPSK ---
    bits_bpsk = randi([0 1], num_symbols, 1);
    bpsk_mod = 2*bits_bpsk - 1;
    received_bpsk = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1);
    demod_bpsk = (received_bpsk > 0);
    ber_bpsk_sim(i) = sum(bits_bpsk ~= demod_bpsk) / num_symbols;
    ber_bpsk_theory(i) = qfunc(sqrt(2*SNR_lin));
    
    % --- QPSK ---
    data_qpsk = randi([0 3], num_symbols, 1);
    qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));
    received_qpsk = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    demod_qpsk = zeros(num_symbols,1);
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) > 0) = 0;
    demod_qpsk(real(received_qpsk) > 0 & imag(received_qpsk) < 0) = 1;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) > 0) = 2;
    demod_qpsk(real(received_qpsk) < 0 & imag(received_qpsk) < 0) = 3;
    ber_qpsk_sim(i) = sum(data_qpsk ~= demod_qpsk) / num_symbols;
    ber_qpsk_theory(i) = qfunc(sqrt(SNR_lin));
    
    % --- BFSK ---
    bits_bfsk = randi([0 1], num_symbols, 1);
    f0 = 1; f1 = 2;
    bfsk_mod = zeros(num_symbols * samples_per_symbol, 1);
    for j = 1:num_symbols
        % اصلاح: جایگزینی عملگر شرطی با if-else
        if bits_bfsk(j) == 0
            freq = f0;
        else
            freq = f1;
        end
        start_idx = (j-1)*samples_per_symbol + 1;
        end_idx = j*samples_per_symbol;
        bfsk_mod(start_idx:end_idx) = cos(2*pi*freq*t_symbol);
    end
    received_bfsk = bfsk_mod + sqrt(noise_var)*randn(size(bfsk_mod));
    demod_bfsk = zeros(num_symbols, 1);
    for j = 1:num_symbols
        start_idx = (j-1)*samples_per_symbol + 1;
        end_idx = j*samples_per_symbol;
        signal_segment = received_bfsk(start_idx:end_idx);
        corr_f0 = sum(signal_segment .* cos(2*pi*f0*t_symbol));
        corr_f1 = sum(signal_segment .* cos(2*pi*f1*t_symbol));
        demod_bfsk(j) = corr_f1 > corr_f0;
    end
    ber_bfsk_sim(i) = sum(bits_bfsk ~= demod_bfsk) / num_symbols;
    ber_bfsk_theory(i) = qfunc(sqrt(SNR_lin)); % BER نظری برای BFSK همزمان
end

% رسم BER با افسانه کامل
figure;
semilogy(SNR_dB_vec, ber_bpsk_sim, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'BPSK شبیه‌سازی');
hold on;
semilogy(SNR_dB_vec, ber_bpsk_theory, 'b--', 'LineWidth', 1.5, 'DisplayName', 'BPSK نظری');
semilogy(SNR_dB_vec, ber_qpsk_sim, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'QPSK شبیه‌سازی');
semilogy(SNR_dB_vec, ber_qpsk_theory, 'r--', 'LineWidth', 1.5, 'DisplayName', 'QPSK نظری');
semilogy(SNR_dB_vec, ber_bfsk_sim, 'g-^', 'LineWidth', 1.5, 'DisplayName', 'BFSK شبیه‌سازی');
semilogy(SNR_dB_vec, ber_bfsk_theory, 'g--', 'LineWidth', 1.5, 'DisplayName', 'BFSK نظری');
title('مقایسه BER عملی و نظری برای گیرنده‌های بهینه در کانال AWGN');
xlabel('SNR (dB)');
ylabel('BER');
legend('show');
grid on;
xlim([0 20]);
ylim([1e-6 1]);

%% --- رسم ---
figure;
semilogy(EbN0_dB, ber_bpsk_sim, 'bo-', 'LineWidth', 1.5, 'DisplayName', 'BPSK شبیه‌سازی');
hold on;
semilogy(EbN0_dB, ber_qpsk_sim, 'rs-', 'LineWidth', 1.5, 'DisplayName', 'QPSK شبیه‌سازی');
semilogy(EbN0_dB, ber_bpsk_theory, 'b--', 'LineWidth', 1.5, 'DisplayName', 'BPSK نظری');
semilogy(EbN0_dB, ber_qpsk_theory, 'r--', 'LineWidth', 1.5, 'DisplayName', 'QPSK نظری');
xlabel('E_b/N_0 (dB)');
ylabel('BER');
title('مقایسه BER برای BPSK و QPSK - محاسبه دقیق');
legend('show', 'Location', 'southwest');
grid on;
xlim([0 20]);
ylim([1e-6 1]);