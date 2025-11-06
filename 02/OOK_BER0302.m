
% On-Off Keying (OOK) modulation is the simplest form of 
% Amplitude-Shift Keying (ASK) modulation, where a carrier
% wave is transmitted for a binary "1" and no carrier wave
% is transmitted for a binary "0"
%%

clc;
close all;
clear all;

% شبیه‌سازی ۲: OOK با نویز AWGN

num_bits = 1000;
bits = randi([0 1], num_bits, 1);
ook_mod = bits; % 0->0, 1->1
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = ook_mod + sqrt(noise_var)*randn(num_bits,1);
demodulated = received > 0.5;
errors = sum(bits ~= demodulated);
ber = errors / num_bits;

% رسم سیگنال (قابلیت plot: شکل موج)
t = 1:num_bits;
figure; stairs(t, received, 'r'); title('سیگنال OOK دریافتی');
xlabel('نمونه'); ylabel('دامنه'); grid on;

disp(['BER برای OOK: ' num2str(ber)]);