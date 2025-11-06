% 
% مبحث ۲.۴: مدولاسیون فاز دیجیتال
% (PSK)
% تمرکز روی
% BPSK و QPSK.

% شبیه‌سازی ۱: مقایسه
% BPSK و QPSK

SNR_dB_vec = 0:2:20;
ber_bpsk = zeros(size(SNR_dB_vec));
ber_qpsk = zeros(size(SNR_dB_vec));
num_symbols = 10000;

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    
    % BPSK
    data = randi([0 1], num_symbols, 1);
    bpsk_mod = 2*data - 1;
    bpsk_rx = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1);
    bpsk_demod = (bpsk_rx < 0);
    ber_bpsk(i) = sum(data ~= bpsk_demod) / num_symbols;
    
    % QPSK
    data_qpsk = randi([0 3], num_symbols, 1);
    qpsk_mod = (1/sqrt(2)) * (2*mod(data_qpsk,2)-1 + 1i*(2*floor(data_qpsk/2)-1));
    qpsk_rx = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    qpsk_demod = zeros(num_symbols,1);
    qpsk_demod(real(qpsk_rx) > 0 & imag(qpsk_rx) > 0) = 0;
    qpsk_demod(real(qpsk_rx) > 0 & imag(qpsk_rx) < 0) = 1;
    qpsk_demod(real(qpsk_rx) < 0 & imag(qpsk_rx) > 0) = 2;
    qpsk_demod(real(qpsk_rx) < 0 & imag(qpsk_rx) < 0) = 3;
    ber_qpsk(i) = sum(data_qpsk ~= qpsk_demod) / num_symbols;
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_bpsk, 'b-o', SNR_dB_vec, ber_qpsk, 'r-s');
title('BER برای BPSK و QPSK'); xlabel('SNR (dB)'); ylabel('BER');
legend('BPSK', 'QPSK'); grid on;

% رسم Constellation
figure;
subplot(1,2,1); plot(bpsk_rx(1:100), 'ro'); title('BPSK Constellation');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on;
subplot(1,2,2); plot(real(qpsk_rx(1:100)), imag(qpsk_rx(1:100)), 'bo'); title('QPSK Constellation');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on;