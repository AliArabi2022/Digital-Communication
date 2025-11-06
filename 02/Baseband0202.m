% شبیه‌سازی ۲: سیگنال پایه‌باند RZ
num_bits = 100;
bits = randi([0 1], num_bits, 1);
nrz_signal = 2*bits - 1;
rz_signal = zeros(2*num_bits, 1);
for i = 1:num_bits
    rz_signal(2*i-1) = nrz_signal(i); % نیمی از زمان
    rz_signal(2*i) = 0; % نیمی دیگر صفر
end

% رسم سیگنال‌ها (قابلیت plot: مقایسه NRZ و RZ)
t = 1:2*num_bits;
figure;
subplot(2,1,1); stairs(1:num_bits, nrz_signal, 'b'); title('سیگنال NRZ');
xlabel('نمونه'); ylabel('دامنه'); grid on;
subplot(2,1,2); stairs(t, rz_signal, 'r'); title('سیگنال RZ');
xlabel('نمونه'); ylabel('دامنه'); grid on;