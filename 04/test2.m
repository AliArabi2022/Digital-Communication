%% QPSK Signal Generation with Gray Coding
clear; close all; clc;

% --------------------- Parameters ---------------------
num_symbols = 1000;
samples_per_symbol = 8;
EbN0_dB = 10;

% --------------------- Generate Bits ---------------------
bits = randi([0 1], 2*num_symbols, 1);
bI   = bits(1:2:end);
bQ   = bits(2:2:end);

% --------------------- Gray Mapping ---------------------
I = 1 - 2 * bI;
Q = 1 - 2 * (bI ~= bQ);

% --------------------- QPSK Symbols (E_s = 1) ---------------------
symbols = (I + 1j*Q) / sqrt(2);

% --------------------- Pulse Shaping (Rectangular) ---------------------
pulse = ones(samples_per_symbol, 1);          % 8x1 pulse

% روش درست: kron برای تکرار پالس در هر نماد
tx_signal = kron(symbols, pulse.');           % 1000 نماد → 8000 نمونه
tx_signal = tx_signal(:).';                   % به بردار ردیفی

% --------------------- Add AWGN (اختیاری) ---------------------
if isfinite(EbN0_dB)
    EbN0_lin = 10^(EbN0_dB/10);
    sigma = 1 / (2 * sqrt(EbN0_lin));
    noise = sigma * (randn(size(tx_signal)) + 1j*randn(size(tx_signal)));
    rx_signal = tx_signal + noise;
else
    rx_signal = tx_signal;
    disp('No noise added.');
end

% --------------------- Plots ---------------------
figure;
scatter(real(symbols), imag(symbols), 50, 'bo', 'filled'); grid on; axis equal;
xlabel('I'); ylabel('Q'); title('QPSK Constellation');
text(0.707,0.707,'00'); text(0.707,-0.707,'01');
text(-0.707,-0.707,'11'); text(-0.707,0.707,'10');

figure;
t = 1:100;
plot(t, real(tx_signal(t)), 'b', 'DisplayName', 'I');
hold on;
plot(t, imag(tx_signal(t)), 'r', 'DisplayName', 'Q');
xlabel('Sample'); ylabel('Amplitude'); title('QPSK Waveform');
legend; grid on;