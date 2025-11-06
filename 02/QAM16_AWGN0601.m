% 
% مبحث ۲.۶: مدولاسیون دامنه و فاز ترکیبی
% (QAM)
% تمرکز روی
% QAM.



% شبیه‌سازی ۱:
% 16-QAM 
% با نویز
% AWGN
SNR_dB_vec = 0:2:20;
ber_vec = zeros(size(SNR_dB_vec));
num_symbols = 10000;

for i = 1:length(SNR_dB_vec)
    data = randi([0 15], num_symbols, 1);
    qam_mod = qammod(data, 16, 'UnitAveragePower', true);
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    demodulated = qamdemod(received, 16, 'UnitAveragePower', true);
    ber_vec(i) = sum(data ~= demodulated) / num_symbols;
end

% رسم BER (قابلیت plot)
figure; semilogy(SNR_dB_vec, ber_vec, 'b-o');
title('BER برای 16-QAM'); xlabel('SNR (dB)'); ylabel('BER'); grid on;

% رسم Constellation
received_plot = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
figure; plot(real(received_plot(1:100)), imag(received_plot(1:100)), 'ro');
title('16-QAM Constellation'); xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on;