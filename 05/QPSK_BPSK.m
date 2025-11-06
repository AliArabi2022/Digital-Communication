% شبیه‌سازی ۱: مقایسه Constellation برای BPSK و QPSK
num_symbols = 1000;
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);

% BPSK
bits = randi([0 1], num_symbols, 1);
bpsk_mod = 2*bits - 1;
bpsk_rx = bpsk_mod + sqrt(noise_var)*randn(num_symbols,1);

% QPSK
data = randi([0 3], num_symbols, 1);
qpsk_mod = (1/sqrt(2)) * (2*mod(data,2)-1 + 1i*(2*floor(data/2)-1));
qpsk_rx = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));

% رسم Constellation (قابلیت plot)
figure;
subplot(1,2,1);
plot(bpsk_rx, zeros(num_symbols,1), 'ro', 'MarkerSize', 5);
title('Constellation برای BPSK');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -1 1]);
subplot(1,2,2);
plot(real(qpsk_rx), imag(qpsk_rx), 'bo', 'MarkerSize', 5);
title('Constellation برای QPSK');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);