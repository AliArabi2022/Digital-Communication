% شبیه‌سازی ۲: تخمین کانال چندمسیری


% شبیه‌سازی ۱: تخمین ضریب کانال
h_true = 0.8; % ضریب کانال واقعی
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = h_true * bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
% تخمین با حداقل مربعات (LS)
h_est = (bpsk_mod' * received) / (bpsk_mod' * bpsk_mod);

% رسم خطای تخمین (قابلیت plot)
figure(1);
plot(1:num_bits, h_true*ones(num_bits,1), 'b-', 'LineWidth', 1.5);
hold on;
plot(1:num_bits, h_est*ones(num_bits,1), 'r--', 'LineWidth', 1.5);
title('تخمین ضریب کانال');
xlabel('نمونه'); ylabel('ضریب کانال'); legend('واقعی', 'تخمینی'); grid on;

disp(['ضریب واقعی: ' num2str(h_true) ', ضریب تخمینی: ' num2str(h_est)]);



num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
h_true2 = [0.7; 0.3]; % پاسخ ضربه کانال
received2 = conv(bpsk_mod, h_true2, 'same') + sqrt(0.01)*randn(num_bits,1);
% تخمین با حداقل مربعات
X = zeros(num_bits, length(h_true2));
for i = 1:length(h_true2)
    X(i:end,i) = bpsk_mod(1:end-i+1);
end
h_est2 = pinv(X) * received2;

% رسم ضرایب (قابلیت plot)
figure(2);
stem(0:length(h_true2)-1, h_true2, 'b-o', 'LineWidth', 1.5);
hold on;
stem(0:length(h_est2)-1, h_est2, 'r-s', 'LineWidth', 1.5);
title('تخمین ضرایب کانال چندمسیری');
xlabel('تاخیر'); ylabel('ضریب'); legend('واقعی', 'تخمینی'); grid on;