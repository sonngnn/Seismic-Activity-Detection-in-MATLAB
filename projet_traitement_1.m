% Load seismic data and extract the 5th recording
load('recording1.mat');
signal = list(5).sismo;
Fs = 100; % Sampling frequency

% Time vector
time = (1:length(signal))/Fs;

% Plot the entire signal
figure;
plot(time, signal);
xlabel('Time (s)');
ylabel('Acceleration (cm/s^2)');
title('Seismic Signal - Entire Recording');

% Plot the entire signal acceleration per acceleration
figure;
subplot(3,1,1)
title('Seismic Signal - Entire Recording');
plot(time, signal(:,1));
xlabel('Time (s)');
ylabel('Amplitude (cm/s^2)');
title('Acceleration North-South ');

subplot(3,1,2)
plot(time, signal(:, 2));
xlabel('Time (s)');
ylabel('Amplitude (cm/s^2)');
title('Acceleration East-West ');

subplot(3,1,3)
plot(time, signal(:, 3));
xlabel('Time (s)');
ylabel('Amplitude (cm/s^2)');
title('Acceleration Up-Down ');