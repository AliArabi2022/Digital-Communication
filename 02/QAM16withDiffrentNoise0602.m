% شبیه‌سازی ۲:
% اثر نویز روی
% 16-QAM

num_symbols = 1000;
data = randi([0 15], num_symbols, 1);
qam_mod = qammod(data, 16, 'UnitAveragePower', true);
SNR_dB_vec = [0 10 20];

figure;
for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    received = qam_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    subplot(1,3,i); plot(real(received), imag(received), 'bo');
    title(['16-QAM Constellation (SNR=' num2str(SNR_dB) ' dB)']);
    xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);
end