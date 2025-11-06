% شبیه‌سازی ۲: گیرنده غیرهمزمان برای DPSK
num_bits = 1000;
bits = randi([0 1], num_bits, 1);
% مدولاسیون DPSK
dpsk_mod = zeros(num_bits, 1);
phase = 0;
for i = 1:num_bits
    phase = phase + pi*bits(i);
    dpsk_mod(i) = exp(1i*phase);
end
SNR_dB = 10; SNR = 10^(SNR_dB/10);
noise_var = 1/(2*SNR);
received = dpsk_mod + sqrt(noise_var)*(randn(num_bits,1) + 1i*randn(num_bits,1));
% دمودولاسیون DPSK
demodulated = zeros(num_bits, 1);
for i = 2:num_bits
    diff_phase = angle(received(i) * conj(received(i-1)));
    demodulated(i) = diff_phase > 0;
end
ber = sum(bits(2:end) ~= demodulated(2:end)) / (num_bits-1);

% رسم Constellation (قابلیت plot)
figure;
plot(real(received), imag(received), 'ro', 'MarkerSize', 5);
title('Constellation برای DPSK غیرهمزمان');
xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);

disp(['BER برای DPSK: ' num2str(ber)]);