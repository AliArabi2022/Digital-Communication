
% مبحث ۳.۷: اثرات نویز و تداخل
% تمرکز روی نویز حرارتی و ISI.
% شبیه‌سازی ۱: اثر
% ISI
% در کانال با پاسخ محدود

% Plot: سیگنال دریافتی و
% Eye Diagram.


% شبیه‌سازی ۱:
% اثر 
% ISI

num_bits = 1000;
bits = randi([0 1], num_bits, 1);
bpsk_mod = 2*bits - 1;
fs = 10; Ts = 1;
upsampled = upsample(bpsk_mod, fs);
h = [0.5; 0.3; 0.2]; % پاسخ ضربه کانال (ISI)
received = conv(upsampled, h, 'same') + sqrt(0.01)*randn(size(upsampled));

% رسم Eye Diagram (قابلیت plot)
eyediagram(received, 2*fs);
title('Eye Diagram برای سیگنال با ISI');
