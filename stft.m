% function stft 

function [X, f, t] = stft(x, w, d, N_fft, Fs)

L = length(x);
N = length(w);
M = floor(L-N/d)+1;
X = zeros(N,M);
%X_w = zeros(N_fft,M);
a = 1;

    for i = 1:M
        if (L < a + N - 1)
            X(:, i) = x(a:L); 
        else 
           X(:, i) = x(a:a+N-1); 
        end
        a = a + d;
    end

    X_w = w.*X;
    X = fft(X_w,N_fft);

f = Fs*(0:1/N_fft:(N_fft-1)/N_fft);
t = (0:M-1) * d / Fs;
end