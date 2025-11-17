% function spectro

function [Sx, f, t] = spectro(x,w,d,N_fft,Fs)

    [X, f, t] = stft(x,w,d,N_fft,Fs);
    Sx = (1/N_fft)*abs(X).^2;

end
        