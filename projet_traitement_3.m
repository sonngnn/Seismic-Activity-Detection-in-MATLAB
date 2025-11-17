% Load seismic data and extract the 5th recording
load('recording1.mat');
signal = list(5).sismo;
Fs = 100; % Sampling frequency

% Define parameters for spectrogram computation
window_length = 100; % Length of the window (in samples)
overlap_length = 99; % Length of overlap between adjacent windows (in samples)
nfft = 512; % Number of points for FFT computation
d = window_length-overlap_length;

w = blackman(nfft);

% Compute spectrogram
[Sx,f,t] = spectro(signal, w, d, nfft, Fs);

% Compute energy in each window of the spectrogram
window_energy = sum(abs(Sx).^2,1); % Parseval's identity
time_vector = (1:length(window_energy)) * d / Fs;

% Plot energy as a function of time
figure;
plot(time_vector, window_energy);
xlabel('Time (s)');
ylabel('Energy');
title('Energy in Each Window of Spectrogram');

% Plot spectrum of P-wave and S-wave windows
[x,f,t] = spectro(signal(:,2), w, d, nfft, Fs);
figure,
imagesc(t,f-Fe/2,10*log10(x));
colorbar;
xlabel("Time (s)");
ylabel("Frequency (Hz)");
title("Power Spectral Density for P-Waves");

[z,f,t] = spectro(signal(:,3), w, d, nfft, Fs);
figure,
imagesc(t,f-Fe/2,10*log10(z));
colorbar;
xlabel("Time (s)");
ylabel("Frequency (Hz)");
title("Power Spectral Density for S-Waves");

