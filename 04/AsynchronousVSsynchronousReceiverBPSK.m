
% شبیه‌سازی: مقایسه گیرنده‌های همزمان و غیرهمزمان برای BFSK
clear all; close all;

% پارامترها
num_bits = 10000; % تعداد بیت‌ها
bits = randi([0 1], num_bits, 1); % تولید بیت‌های تصادفی
fs = 100; % نرخ نمونه‌برداری (نمونه در ثانیه)
Ts = 1; % دوره هر سمبل (ثانیه)
samples_per_symbol = fs * Ts; % تعداد نمونه‌ها در هر سمبل
t_symbol = (0:1/fs:Ts-1/fs)'; % بردار زمانی برای یک سمبل [100, 1]
f0 = 1; % فرکانس برای بیت 0 (Hz)
f1 = 2; % فرکانس برای بیت 1 (Hz)

% تولید سیگنال BFSK
bfsk_mod = zeros(num_bits * samples_per_symbol, 1); % سیگنال نهایی
for j = 1:num_bits
    % انتخاب فرکانس بر اساس بیت
    if bits(j) == 0
        freq = f0;
    else
        freq = f1;
    end
    % تولید سیگنال سینوسی برای سمبل فعلی
    start_idx = (j-1)*samples_per_symbol + 1;
    end_idx = j*samples_per_symbol;
    bfsk_mod(start_idx:end_idx) = cos(2*pi*freq*t_symbol);
end

% حلقه برای محاسبه BER در SNRهای مختلف
SNR_dB_vec = 0:2:20;
ber_coherent = zeros(size(SNR_dB_vec));
ber_noncoherent = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    % اضافه کردن نویز AWGN
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    noise = sqrt(noise_var) * randn(size(bfsk_mod));
    received = bfsk_mod + noise;

    % گیرنده همزمان
    demod_coherent = zeros(num_bits, 1);
    corr_output = zeros(num_bits, 2); % برای Constellation Diagram
    for j = 1:num_bits
        start_idx = (j-1)*samples_per_symbol + 1;
        end_idx = j*samples_per_symbol;
        signal_segment = received(start_idx:end_idx);
        % همبستگی با فرکانس‌های f0 و f1
        corr_f0 = sum(signal_segment .* cos(2*pi*f0*t_symbol));
        corr_f1 = sum(signal_segment .* cos(2*pi*f1*t_symbol));
        corr_output(j, :) = [corr_f0, corr_f1];
        demod_coherent(j) = double(corr_f1 > corr_f0);
    end
    ber_coherent(i) = sum(bits ~= demod_coherent) / num_bits;

    % گیرنده غیرهمزمان
    demod_noncoherent = zeros(num_bits, 1);
    for j = 1:num_bits
        start_idx = (j-1)*samples_per_symbol + 1;
        end_idx = j*samples_per_symbol;
        signal_segment = received(start_idx:end_idx);
        % همبستگی غیرهمزمان (با استفاده از envelope)
        corr_f0 = abs(sum(signal_segment .* exp(-1i*2*pi*f0*t_symbol)));
        corr_f1 = abs(sum(signal_segment .* exp(-1i*2*pi*f1*t_symbol)));
        corr_output(j, :) = [corr_f0, corr_f1]; % ذخیره برای Constellation
        demod_noncoherent(j) = double(corr_f1 > corr_f0);
    end
    ber_noncoherent(i) = sum(bits ~= demod_noncoherent) / num_bits;

    % رسم Constellation Diagram برای آخرین SNR
    if i == length(SNR_dB_vec)
        figure('Name', 'Constellation Diagram');
        plot(corr_output(bits==0,1), corr_output(bits==0,2), 'ro', 'MarkerSize', 5, 'DisplayName', 'بیت 0');
        hold on;
        plot(corr_output(bits==1,1), corr_output(bits==1,2), 'bo', 'MarkerSize', 5, 'DisplayName', 'بیت 1');
        title(['Constellation Diagram برای BFSK غیرهمزمان (SNR=' num2str(SNR_dB) ' dB)']);
        xlabel('همبستگی با f0'); ylabel('همبستگی با f1');
        legend('show'); grid on; axis equal;
    end
end

% رسم BER (قابلیت plot)
figure('Name', 'مقایسه BER');
semilogy(SNR_dB_vec, ber_coherent, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'همزمان');
hold on;
semilogy(SNR_dB_vec, ber_noncoherent, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'غیرهمزمان');
title('مقایسه BER برای گیرنده‌های BFSK همزمان و غیرهمزمان');
xlabel('SNR (dB)'); ylabel('BER');
legend('show'); grid on;

% نمایش BER برای آخرین SNR
disp(['BER برای گیرنده همزمان (SNR=' num2str(SNR_dB_vec(end)) ' dB): ' num2str(ber_coherent(end))]);
disp(['BER برای گیرنده غیرهمزمان (SNR=' num2str(SNR_dB_vec(end)) ' dB): ' num2str(ber_noncoherent(end))]);