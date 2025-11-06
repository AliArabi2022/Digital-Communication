% مبحث ۲.۹: احتمال خطا در سیستم‌های مدولاسیون دیجیتال
% این بخش تحلیل نظری و عملی
% BER 
% را پوشش می‌دهد. شبیه‌سازی‌ها
% BER 
% نظری و عملی را مقایسه می‌کنند.
% Plot: BER نظری و عملی.





% شبیه‌سازی ۱: مقایسه BER نظری و عملی BPSK
SNR_dB_vec = 0:2:20;
ber_sim = zeros(size(SNR_dB_vec));
ber_theory = zeros(size(SNR_dB_vec));
num_bits = 10000;

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    bits = randi([0 1], num_bits, 1);
    bpsk_mod = 2*bits - 1;
    received = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    demodulated = received < 0;
    ber_sim(i) = sum(bits ~= demodulated) / num_bits;
    ber_theory(i) = qfunc(sqrt(2*SNR));
end

% رسم BER (قابلیت plot)
figure; semilogy(SNR_dB_vec, ber_sim, 'b-o', SNR_dB_vec, ber_theory, 'r--');
title('مقایسه BER نظری و عملی برای BPSK'); xlabel('SNR (dB)'); ylabel('BER');
legend('شبیه‌سازی', 'نظری'); grid on;



% شبیه‌سازی ۲: مقایسه BER نظری و عملی QPSK
SNR_dB_vec = 0:2:20;
ber_sim = zeros(size(SNR_dB_vec));
ber_theory = zeros(size(SNR_dB_vec));
num_symbols = 10000;

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    data = randi([0 3], num_symbols, 1);
    qpsk_mod = (1/sqrt(2)) * (2*mod(data,2)-1 + 1i*(2*floor(data/2)-1));
    received = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    demodulated = zeros(num_symbols,1);
    demodulated(real(received) > 0 & imag(received) > 0) = 0;
    demodulated(real(received) > 0 & imag(received) < 0) = 1;
    demodulated(real(received) < 0 & imag(received) > 0) = 2;
    demodulated(real(received) < 0 & imag(received) < 0) = 3;
    ber_sim(i) = sum(data ~= demodulated) / num_symbols;
    ber_theory(i) = qfunc(sqrt(SNR));
end

% رسم BER (قابلیت plot)
figure; semilogy(SNR_dB_vec, ber_sim, 'b-o', SNR_dB_vec, ber_theory, 'r--');
title('مقایسه BER نظری و عملی برای QPSK'); xlabel('SNR (dB)'); ylabel('BER');
legend('شبیه‌سازی', 'نظری'); grid on;