
% مبحث ۳.۴: مدل‌های کانال‌های با محوشدگی
% تمرکز روی محوشدگی رایلی و رایسین.
% شبیه‌سازی １:
% BPSK
% در کانال رایلی
%Plot: Constellation و BER.


clc
clear all;
close all;


num_bits = 10000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
% محوشدگی رایلی
h = (randn(num_bits,1) + 1i*randn(num_bits,1))/sqrt(2); % ضریب کانال رایلی
received = h .* bpsk_mod + sqrt(noise_var)*(randn(num_bits,1) + 1i*randn(num_bits,1));
% دمودولاسیون بدون اطلاعات کانال
demodulated = (real(received) < 0);
ber = sum(bits ~= demodulated) / num_bits;

% رسم Constellation (قابلیت plot)
figure;
plot(real(received), imag(received), 'ro', 'MarkerSize', 5);
title('Constellation برای BPSK در کانال رایلی');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-3 3 -3 3]);

disp(['BER در کانال رایلی: ' num2str(ber)]);

%%

% شبیه‌سازی ۲: مقایسه
% AWGN 
% و رایلی


SNR_dB_vec = 0:2:20;
ber_awgn = zeros(size(SNR_dB_vec));
ber_rayleigh = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    bits = randi([0 1], num_bits, 1);
    bpsk_mod = 2*bits - 1;
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    % AWGN
    awgn_rx = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
    awgn_demod = (awgn_rx < 0);
    ber_awgn(i) = sum(bits ~= awgn_demod) / num_bits;
    % رایلی
    h = (randn(num_bits,1) + 1i*randn(num_bits,1))/sqrt(2);
    rayleigh_rx = h .* bpsk_mod + sqrt(noise_var)*(randn(num_bits,1) + 1i*randn(num_bits,1));
    rayleigh_demod = (real(rayleigh_rx) < 0);
    ber_rayleigh(i) = sum(bits ~= rayleigh_demod) / num_bits;
end

% رسم BER (قابلیت plot)
figure;
semilogy(SNR_dB_vec, ber_awgn, 'b-o', SNR_dB_vec, ber_rayleigh, 'r-s');
title('مقایسه BER در کانال‌های AWGN و رایلی');
xlabel('SNR (dB)'); ylabel('BER');
legend('AWGN', 'رایلی'); grid on;