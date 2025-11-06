% شبیه‌سازی ۲: گیرنده بهینه برای 16-QAM
clear all; close all;

% پارامترها
num_symbols = 10000;
data = randi([0 15], num_symbols, 1); % داده تصادفی برای 16-QAM
qam_mod = qammod(data, 16, 'UnitAveragePower', true); % مدولاسیون 16-QAM
SNR_dB_vec = 0:2:20; % محدوده SNR
ber_vec = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    % کانال AWGN
    received = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    % دمودولاسیون بهینه (حداقل فاصله)
    demodulated = qamdemod(received, 16, 'UnitAveragePower', true);
    ber_vec(i) = sum(data ~= demodulated) / num_symbols;
end

% رسم Constellation برای SNR=10 dB
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
figure('Name', 'Constellation Diagram');
plot(real(received), imag(received), 'ro', 'MarkerSize', 5);
title(['Constellation برای 16-QAM (SNR=' num2str(SNR_dB) ' dB)']);
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);

% رسم BER (قابلیت plot)
figure('Name', 'BER برای 16-QAM');
semilogy(SNR_dB_vec, ber_vec, 'b-o', 'LineWidth', 1.5);
title('نرخ خطای بیت برای 16-QAM');
xlabel('SNR (dB)'); ylabel('BER'); grid on;

disp(['BER برای 16-QAM در SNR=10 dB: ' num2str(ber_vec(6))]);