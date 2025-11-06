% شبیه‌سازی گیرنده غیرهمزمان برای BFSK (مبحث ۴.۳)
% محاسبه BER عملی و نظری و رسم Constellation Diagram

clc; clear all; close all;

% پارامترها
num_bits = 1e6; % تعداد بیت‌ها برای دقت بالا
bits = randi([0 1], num_bits, 1); % بیت‌های تصادفی
fs = 100; Ts = 1; % نرخ نمونه‌برداری و دوره سمبل
samples_per_symbol = fs * Ts;
t_symbol = (0:1/fs:Ts-1/fs)'; % بردار زمانی
f0 = 1; f1 = 2; % فرکانس‌های BFSK

% تولید سیگنال BFSK
bfsk_mod = zeros(num_bits * samples_per_symbol, 1);
for i = 1:num_bits

    if bits(i) == 0
        freq = f0;
    else
        freq = f1;
    end
    start_idx = (i-1)*samples_per_symbol + 1;
    end_idx = i*samples_per_symbol;
    bfsk_mod(start_idx:end_idx) = cos(2*pi*freq*t_symbol);
end

% اضافه کردن نویز AWGN
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = bfsk_mod + sqrt(noise_var)*randn(size(bfsk_mod));

% دمودولاسیون غیرهمزمان
demodulated = zeros(num_bits, 1);
corr_output = zeros(num_bits, 2);
for i = 1:num_bits
    start_idx = (i-1)*samples_per_symbol + 1;
    end_idx = i*samples_per_symbol;
    signal_segment = received(start_idx:end_idx);
    corr_f0 = abs(sum(signal_segment .* exp(-1i*2*pi*f0*t_symbol))); % همبستگی غیرهمزمان
    corr_f1 = abs(sum(signal_segment .* exp(-1i*2*pi*f1*t_symbol)));
    corr_output(i, :) = [corr_f0, corr_f1];
    demodulated(i) = corr_f1 > corr_f0;
end
ber_sim = sum(bits ~= demodulated) / num_bits;
ber_theory = 0.5 * exp(-SNR/2); % BER نظری برای BFSK غیرهمزمان

% رسم Constellation Diagram
figure;
plot(corr_output(bits==0,1), corr_output(bits==0,2), 'ro', 'MarkerSize', 5, 'DisplayName', 'بیت 0');
hold on;
plot(corr_output(bits==1,1), corr_output(bits==1,2), 'bo', 'MarkerSize', 5, 'DisplayName', 'بیت 1');
title(['Constellation Diagram برای BFSK غیرهمزمان (SNR=' num2str(SNR_dB) ' dB)']);
xlabel('همبستگی با f0'); ylabel('همبستگی با f1');
legend('show'); grid on; axis equal;

% نمایش BER
disp(['BER عملی برای BFSK غیرهمزمان: ' num2str(ber_sim)]);
disp(['BER نظری برای BFSK غیرهمزمان: ' num2str(ber_theory)]);

% شبیه‌سازی اضافی: BER در مقابل SNR
SNR_dB_vec = 0:2:20;
ber_sim_vec = zeros(size(SNR_dB_vec));
ber_theory_vec = zeros(size(SNR_dB_vec));
for i = 1:length(SNR_dB_vec)
    SNR = 10^(SNR_dB_vec(i)/10);
    noise_var = 1/(2*SNR);
    received = bfsk_mod + sqrt(noise_var)*randn(size(bfsk_mod));
    demodulated = zeros(num_bits, 1);
    for j = 1:num_bits
        start_idx = (j-1)*samples_per_symbol + 1;
        end_idx = j*samples_per_symbol;
        signal_segment = received(start_idx:end_idx);
        corr_f0 = abs(sum(signal_segment .* exp(-1i*2*pi*f0*t_symbol)));
        corr_f1 = abs(sum(signal_segment .* exp(-1i*2*pi*f1*t_symbol)));
        demodulated(j) = corr_f1 > corr_f0;
    end
    ber_sim_vec(i) = sum(bits ~= demodulated) / num_bits;
    ber_theory_vec(i) = 0.5 * exp(-SNR/2); % BER نظری
end

% رسم BER در مقابل SNR
figure;
semilogy(SNR_dB_vec, ber_sim_vec, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'BFSK غیرهمزمان - شبیه‌سازی');
hold on;
semilogy(SNR_dB_vec, ber_theory_vec, 'b--', 'LineWidth', 1.5, 'DisplayName', 'BFSK غیرهمزمان - نظری');
title('مقایسه BER عملی و نظری برای گیرنده غیرهمزمان BFSK');
xlabel('SNR (dB)'); ylabel('BER');
legend('show'); grid on;
xlim([0 20]); ylim([1e-6 1]);