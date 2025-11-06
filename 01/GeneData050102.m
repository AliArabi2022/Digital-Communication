% مبحث ۱.۵: منبع اطلاعات
% تمرکز روی تولید داده‌های دیجیتال.
% شبیه‌سازی ۱:
% تولید منبع باینری تصادفی و
% entropy
% Plot: histogram توزیع بیت‌ها.
%%
clc; close all; clear all;
% شبیه‌سازی 1: منبع اطلاعات باینری تصادفی
num_symbols = 10000;
bits = randi([0 1], num_symbols, 1);
p0 = sum(bits==0)/num_symbols;
p1 = 1 - p0;
entropy = - (p0*log2(p0) + p1*log2(p1));  % آنتروپی

% رسم histogram (قابلیت plot: توزیع منبع)
figure(1);
histogram(bits, 'BinEdges', [-0.5 0.5 1.5]);
title(['توزیع منبع باینری (آنتروپی = ' num2str(entropy) ')']);
xlabel('بیت');
ylabel('تعداد');
grid on;

disp(['آنتروپی منبع: ' num2str(entropy)]);


% شبیه‌سازی 2: منبع با احتمال نابرابر (مثل متن)
p = [0.8 0.2];  % احتمال 0 و 1
bits = randsample([0 1], 10000, true, p);
p0_est = sum(bits==0)/10000;
entropy = -sum(p .* log2(p));

% رسم
figure(2);
histogram(bits, 'BinEdges', [-0.5 0.5 1.5]);
title(['توزیع منبع نامتعادل (آنتروپی = ' num2str(entropy) ')']);
xlabel('بیت');
ylabel('تعداد');
grid on;