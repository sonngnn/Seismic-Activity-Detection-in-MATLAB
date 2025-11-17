% Load seismic data and extract the 5th recording
load('recording1.mat');
signal = list(5).sismo;
Fs = 100; % Sampling frequency

% Define parameters for spectrogram computation
window_length = 100; % Length of the window (in samples)
overlap_length = 99; % Length of overlap between adjacent windows (in samples)
nfft = 214; % Number of points for FFT computation
d = window_length - overlap_length;

w = blackman(nfft);

% Compute spectrogram
[Sx,f,t] = spectro(signal, w, d, nfft, Fs);

% Plot spectrogram
figure;
imagesc(t, f, 10*log10(Sx));
axis xy; 
xlabel('Time (s)');
ylabel('Frequency (Hz)');
title('Spectrogram of Recording 5');
