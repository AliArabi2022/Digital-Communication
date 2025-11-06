clc; clear all; close all;% Custom FM Waveform with Triangular Envelope for MATLAB R2023b
% Define parameters
fs = 100e6; % Sample rate (Hz)
pulseDuration = 100e-6; % Pulse duration (seconds)
prf = 10e3; % Pulse repetition frequency (Hz)
numSamples = round(fs * pulseDuration); % Number of samples in one pulse

% Define triangular envelope as a function handle
triangularEnvelope = @(t) 1 - abs(2 * t / pulseDuration - 1);

% Define custom frequency (linear chirp from 0 to 50 kHz)
freqStart = 0; % Start frequency (Hz)
freqEnd = 50e3; % End frequency (Hz)
customFrequency = @(t) freqStart + (freqEnd - freqStart) * (t / pulseDuration);

% Create custom FM waveform object
fmWaveform = phased.CustomFMWaveform(SampleRate=fs,CustomEnvelope=triangularEnvelope);

% Generate the waveform
waveform = fmWaveform();

% Create time vector for plotting
t = (0:numSamples-1) / fs;

% Evaluate envelope and frequency for plotting
envelopeValues = triangularEnvelope(t);
envelopeValues = max(envelopeValues, 0); % Ensure non-negative
frequencyValues = customFrequency(t);

% Plot results
figure;

% Plot triangular envelope
subplot(3,1,1);
plot(t * 1e6, envelopeValues);
title('Triangular Envelope');
xlabel('Time (\mus)');
ylabel('Amplitude');
grid on;

% Plot frequency variation
subplot(3,1,2);
plot(t * 1e6, frequencyValues * 1e-3);
title('Frequency Variation (Linear Chirp)');
xlabel('Time (\mus)');
ylabel('Frequency (kHz)');
grid on;

% Plot real part of the FM waveform
subplot(3,1,3);
plot(t * 1e6, real(waveform));
title('Real Part of Custom FM Waveform');
xlabel('Time (\mus)');
ylabel('Amplitude');
grid on;

% Release the waveform object
release(fmWaveform);