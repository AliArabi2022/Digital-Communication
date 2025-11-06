
% شبیه‌سازی: مقایسه BER برای BPSK و FSK غیرهمزمان
clear all; close all;

% پارامترها
num_bits = 1e6; % تعداد بیت‌ها (افزایش برای دقت بیشتر)
num_trials = 5; % تعداد تکرار برای میانگین‌گیری
fs = 100; % نرخ نمونه‌برداری (نمونه در ثانیه)
Ts = 1; % دوره هر سمبل (ثانیه)
samples_per_symbol = fs * Ts; % تعداد نمونه‌ها در هر سمبل
t_symbol = (0:1/fs:Ts-1/fs)'; % بردار زمانی برای یک سمبل [100, 1]
f0 = 1; % فرکانس برای بیت 0 (Hz)
f1 = 2; % فرکانس برای بیت 1 (Hz)

% حلقه برای محاسبه BER در SNRهای مختلف
SNR_dB_vec = 0:2:20;
ber_bpsk = zeros(size(SNR_dB_vec));
ber_fsk = zeros(size(SNR_dB_vec));

for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    
    % میانگین‌گیری برای چندین اجرا
    ber_bpsk_trial = zeros(1, num_trials);
    ber_fsk_trial = zeros(1, num_trials);
    
    for trial = 1:num_trials
        bits = randi([0 1], num_bits, 1); % تولید بیت‌های تصادفی
        
        % BPSK
        bpsk_mod = 2*bits - 1; % مدولاسیون BPSK: 0->-1, 1->+1
        bpsk_rx = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
        bpsk_demod = (bpsk_rx < 0);
        ber_bpsk_trial(trial) = sum(bits ~= bpsk_demod) / num_bits;
        
        % FSK
        fsk_mod = zeros(num_bits * samples_per_symbol, 1);
        corr_output = zeros(num_bits, 2); % برای Constellation Diagram
        for j = 1:num_bits
            % انتخاب فرکانس بر اساس بیت
            if bits(j) == 0
                freq = f0;
            else
                freq = f1;
            end
            start_idx = (j-1)*samples_per_symbol + 1;
            end_idx = j*samples_per_symbol;
            fsk_mod(start_idx:end_idx) = cos(2*pi*freq*t_symbol);
        end
        fsk_rx = fsk_mod + sqrt(noise_var)*randn(size(fsk_mod));
        fsk_demod = zeros(num_bits, 1);
        for j = 1:num_bits
            start_idx = (j-1)*samples_per_symbol + 1;
            end_idx = j*samples_per_symbol;
            signal_segment = fsk_rx(start_idx:end_idx);
            corr_f0 = abs(sum(signal_segment .* exp(-1i*2*pi*f0*t_symbol)));
            corr_f1 = abs(sum(signal_segment .* exp(-1i*2*pi*f1*t_symbol)));
            corr_output(j, :) = [corr_f0, corr_f1]; % ذخیره برای Constellation
            fsk_demod(j) = double(corr_f1 > corr_f0);
        end
        ber_fsk_trial(trial) = sum(bits ~= fsk_demod) / num_bits;
        
        % رسم Constellation Diagram برای آخرین SNR و اولین اجرا
        if i == length(SNR_dB_vec) && trial == 1
            figure('Name', 'Constellation Diagram');
            plot(corr_output(bits==0,1), corr_output(bits==0,2), 'ro', 'MarkerSize', 5, 'DisplayName', 'بیت 0');
            hold on;
            plot(corr_output(bits==1,1), corr_output(bits==1,2), 'bo', 'MarkerSize', 5, 'DisplayName', 'بیت 1');
            title(['Constellation Diagram برای FSK غیرهمزمان (SNR=' num2str(SNR_dB) ' dB)']);
            xlabel('همبستگی با f0'); ylabel('همبستگی با f1');
            legend('show'); grid on; axis equal;
        end
    end
    
    % میانگین‌گیری BER
    ber_bpsk(i) = mean(ber_bpsk_trial);
    ber_fsk(i) = mean(ber_fsk_trial);
end

% رسم BER (قابلیت plot)
figure('Name', 'مقایسه BER');
semilogy(SNR_dB_vec, ber_bpsk, 'b-o', 'LineWidth', 1.5, 'DisplayName', 'BPSK');
hold on;
semilogy(SNR_dB_vec, ber_fsk, 'r-s', 'LineWidth', 1.5, 'DisplayName', 'FSK غیرهمزمان');
title('مقایسه BER برای BPSK و FSK غیرهمزمان');
xlabel('SNR (dB)'); ylabel('BER');
legend('show'); grid on;

% نمایش BER برای آخرین SNR
disp(['BER برای BPSK (SNR=' num2str(SNR_dB_vec(end)) ' dB): ' num2str(ber_bpsk(end))]);
disp(['BER برای FSK غیرهمزمان (SNR=' num2str(SNR_dB_vec(end)) ' dB): ' num2str(ber_fsk(end))]);
