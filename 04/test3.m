clear; close all; clc;

EbN0_dB = 0:2:20;
num_symbols = 1e6;
ber_bpsk_sim = zeros(size(EbN0_dB));
ber_qpsk_sim = zeros(size(EbN0_dB));
ber_bfsk_sim = zeros(size(EbN0_dB));

for idx = 1:length(EbN0_dB)
    EbN0 = 10^(EbN0_dB(idx)/10);
    
    % --- BPSK ---
    bits = randi([0 1], num_symbols, 1);
    s = 2*bits - 1;  % E_b = 1
    noise = sqrt(1/(2*EbN0)) * randn(num_symbols,1);
    r = s + noise;
    demod = r > 0;
    ber_bpsk_sim(idx) = mean(bits ~= demod);
    
    % --- QPSK ---
    bits_vec = randi([0 1], 2*num_symbols, 1);
    bI = bits_vec(1:2:end);
    bQ = bits_vec(2:2:end);
    
    % مدولاسیون Gray
    I = 2*bI - 1;
    Q = 2*bQ - 1;
    I(bI==1 & bQ==1) = -I(bI==1 & bQ==1);  % 11 → -1
    I(bI==1 & bQ==0) = -I(bI==1 & bQ==0);  % 10 → -1
    
    s_qpsk = (I + 1j*Q) * sqrt(2)/2;  % E_s = 2 → E_b = 1
    noise = sqrt(1/(4*EbN0)) * (randn(num_symbols,1) + 1j*randn(num_symbols,1));
    r_qpsk = s_qpsk + noise;
    
    % دمودولاسیون
    I_hat = real(r_qpsk) > 0;
    Q_hat = imag(r_qpsk) > 0;
    
    % برگرداندن Gray
    demod_I = double(I_hat);
    demod_Q = double(Q_hat);
    demod_I(~I_hat & Q_hat) = 1;  demod_Q(~I_hat & Q_hat) = 0;   % -+ → 10
    demod_I(~I_hat & ~Q_hat) = 1; demod_Q(~I_hat & ~Q_hat) = 1;  % -- → 11
    
    ber_qpsk_sim(idx) = mean([bI ~= demod_I; bQ ~= demod_Q]);
    
    % --- BFSK ---
    bits_fsk = randi([0 1], num_symbols, 1);
    s_fsk = 2*bits_fsk - 1;
    noise_fsk = sqrt(1/(2*EbN0)) * randn(num_symbols,1);
    r_fsk = s_fsk + noise_fsk;
    demod_fsk = r_fsk > 0;
    ber_bfsk_sim(idx) = mean(bits_fsk ~= demod_fsk);
end

% رسم
figure;
semilogy(EbN0_dB, ber_bpsk_sim, 'bo-', 'DisplayName', 'BPSK');
hold on;
semilogy(EbN0_dB, ber_qpsk_sim, 'rs-', 'DisplayName', 'QPSK');
semilogy(EbN0_dB, ber_bfsk_sim, 'g^-', 'DisplayName', 'BFSK');
semilogy(EbN0_dB, qfunc(sqrt(2*10.^(EbN0_dB/10))), 'b--', 'DisplayName', 'نظری');
xlabel('E_b/N_0 (dB)'); ylabel('BER'); title('BER برای BPSK، QPSK، BFSK'); 
legend('show'); grid on; xlim([0 20]); ylim([1e-6 1]);