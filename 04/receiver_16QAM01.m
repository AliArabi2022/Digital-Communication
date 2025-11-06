% شبیه‌سازی ۱: گیرنده بهینه برای 16-QAM
num_symbols = 10000;
data = randi([0 15], num_symbols, 1);
qam_mod = qammod(data, 16, 'UnitAveragePower', true);
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
demodulated = qamdemod(received, 16, 'UnitAveragePower', true);
ber = sum(data ~= demodulated) / num_symbols;

% رسم Constellation (قابلیت plot)
figure;
plot(real(received), imag(received), 'ro', 'MarkerSize', 5);
title('Constellation برای 16-QAM');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);

disp(['BER برای 16-QAM: ' num2str(ber)]);