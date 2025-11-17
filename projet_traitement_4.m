% Load seismic data and extract the signal of station s
load('recording1.mat');
s = 5; % Station index
Fe = 100;
az = list(s).sismo(:, 3); % Assuming az represents the vertical component
Fs = 100; % Sampling frequency
Tl = 1; % Duration for STA (1 second)
TL = 5; % Duration for LTA (5 seconds)
Gamma = 2.5; % Threshold value for STA/LTA ratio
to = list(s).offset; % Timing offset

% Detect P-wav
[tp,np] = sta_lta(az,Fe, Tl, TL, Gamma, to);
tp1 = zeros(6,1);
np1 = zeros(6,1);
for i=1:6
    [tp1(i), np1(i)] = sta_lta(list(i).sismo(:,3), Fe, Tl, TL, Gamma, to);
end
disp(tp1);
disp(np1);

% Display result
fprintf('P-wave detected at time: %.2f seconds\n', tp);