% Plot: Constellation 
% با 
% SNR
% های
% مختلف.



% شبیه‌سازی ۲: اثر نویز روی
% QPSK
num_symbols = 1000;
data = randi([0 3], num_symbols, 1);
qpsk_mod = (1/sqrt(2)) * (2*mod(data,2)-1 + 1i*(2*floor(data/2)-1));

% SNRهای مختلف
SNR_dB_vec = [0 10 20];
figure;
for i = 1:length(SNR_dB_vec)
    SNR_dB = SNR_dB_vec(i);
    SNR = 10^(SNR_dB/10);
    noise_var = 1/(2*SNR);
    qpsk_rx = qpsk_mod + sqrt(noise_var)*(randn(num_symbols,1) + 1i*randn(num_symbols,1));
    
    subplot(1,3,i); plot(real(qpsk_rx), imag(qpsk_rx), 'bo');
    title(['QPSK Constellation (SNR=' num2str(SNR_dB) ' dB)']);
    xlabel('بخش حقیقی'); ylabel('بخش موهومی'); grid on; axis([-2 2 -2 2]);
end