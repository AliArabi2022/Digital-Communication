% 
% مبحث ۳.۲: مدل‌های ریاضی برای کانال‌های ارتباطی
% این بخش مدل‌های ریاضی مثل
% AWGN و fading 
% را معرفی می‌کند.
% شبیه‌سازی‌ها روی مدل‌های پایه تمرکز دارند.
% Plot: Constellation Diagram.





% شبیه‌سازی ۱: مقایسه کانال
% AWGN و تضعیف



num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
% کانال AWGN
awgn_rx = bpsk_mod + sqrt(noise_var)*randn(num_bits,1);
% کانال با تضعیف
alpha = 0.5;
attenuated_rx = alpha * bpsk_mod + sqrt(noise_var)*randn(num_bits,1);

% رسم Constellation (قابلیت plot)
figure;
subplot(1,2,1);
plot(awgn_rx, zeros(num_bits,1), 'ro', 'MarkerSize', 5);
title('Constellation برای کانال AWGN');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -1 1]);
subplot(1,2,2);
plot(attenuated_rx, zeros(num_bits,1), 'bo', 'MarkerSize', 5);
title('Constellation برای کانال با تضعیف');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -1 1]);


%%


% اضافه کردن فاز تصادفی
phase_shift = rand(num_bits,1) * 2 * pi; % فاز تصادفی بین 0 تا 2pi
received = bpsk_mod .* exp(1i*phase_shift) + sqrt(noise_var)*(randn(num_bits,1) + 1i*randn(num_bits,1));

% رسم Constellation (قابلیت plot)
figure;
plot(real(received), imag(received), 'ro', 'MarkerSize', 5);
title('Constellation با نویز و فاز تصادفی');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);



%%


