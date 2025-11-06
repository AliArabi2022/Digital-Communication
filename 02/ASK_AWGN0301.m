% مبحث ۲.۳: مدولاسیون دامنه دیجیتال
% (ASK)
% تمرکز روی
% ASK و OOK.
% Plot: Constellation و BER vs SNR.



% شبیه‌سازی ۱ :
% 4-ASK 
% با نویز
% AWGN

SNR_dB_vec = 0:2:20;
ber_vec = zeros(size(SNR_dB_vec));
num_symbols = 10000;

for i = 1:length(SNR_dB_vec)
    data = randi([0 3], num_symbols, 1);
    ask_mod = data / 3; % 0, 1/3, 2/3, 1
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = ask_mod + sqrt(noise_var)*randn(num_symbols,1);
    % دمودولاسیون با آستانه‌های 1/6, 3/6, 5/6
    demodulated = zeros(num_symbols,1);
    demodulated(received < 1/6) = 0;
    demodulated(received >= 1/6 & received < 3/6) = 1;
    demodulated(received >= 3/6 & received < 5/6) = 2;
    demodulated(received >= 5/6) = 3;
    errors = sum(data ~= demodulated);
    ber_vec(i) = errors / num_symbols;
end

% رسم BER (قابلیت plot: عملکرد)
figure;
semilogy(SNR_dB_vec, ber_vec, 'b-o'); title('BER برای 4-ASK');
xlabel('SNR (dB)'); ylabel('BER'); grid on;

x = [1/6,1/6];
x1 = [3/6,3/6];
x2 = [5/6,5/6];
y = [-0.2,0.2];

% رسم Constellation
received_plot = ask_mod + sqrt(noise_var)*randn(num_symbols,1);

figure;
plot(received_plot, zeros(num_symbols,1), 'ro');
line(x,y,'Color','blue','LineStyle','--');
line(x1,y,'Color','blue','LineStyle','--');
line(x2,y,'Color','blue','LineStyle','--');
title('4-ASK Constellation');
xlabel('دامنه');
ylabel('صفر');
grid on;