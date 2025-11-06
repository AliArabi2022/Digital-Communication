
%1.1

% مبحث ۱.۱: عناصر یک سیستم ارتباطی دیجیتال
% 
% این مبحث اجزای پایه سیستم (منبع، مدولاسیون، کانال، دمودولاسیون، تشخیص) را توصیف می‌کند.
% شبیه‌سازی‌ها یک سیستم
% end-to-end BPSK
% را نشان می‌دهند.
% شبیه‌سازی ۱: سیستم
% BPSK
% بدون نویز
% (End-to-End بدون خطا)
% این کد بیت‌های تصادفی تولید می‌کند، مدوله می‌کند
% ، از کانال بدون نویز عبور می‌دهد، دمودوله 
% و BER=0
% محاسبه می‌کند.
% Plot:
% سیگنال مدوله و
% constellation.



%%
% تولید بیت‌های تصادفی به عنوان منبع اطلاعات
num_bits = 1000;
bits = randi([0 1], num_bits, 1);

% مدولاسیون BPSK: 0 -> 1, 1 -> -1
modulated = 2*bits - 1;

% کانال بدون نویز (هدف: نمایش عناصر سیستم)
received = modulated;

% دمودولاسیون: آستانه 0 برای تشخیص
demodulated = (received < 0);

% محاسبه نرخ خطای بیت (BER)
errors = sum(bits ~= demodulated);
ber = errors / num_bits;

% رسم سیگنال مدوله شده (قابلیت plot: نمایش شکل موج)
t = 1:length(modulated);
figure(1);
plot(t, modulated, 'b-', 'LineWidth', 1.5);
title('سیگنال مدوله شده BPSK');
xlabel('زمان (نمونه)');
ylabel('آمپلیتود');
ylim([-2 2])
grid on;

% رسم constellation diagram (قابلیت plot: نقاط مدولاسیون)
figure(2);
plot(real(modulated), imag(modulated), 'ro', 'MarkerSize', 8);
title('نقشه constellation BPSK');
xlabel('بخش حقیقی');
ylabel('بخش موهومی');
grid on;
axis([-2 2 -2 2]);

disp(['BER بدون نویز: ' num2str(ber)]);  % خروجی: 0