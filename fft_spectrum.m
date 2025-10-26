% FFT_SPECTRUM  Calcula el espectro de magnitudes de una señal temporal
% usando la Transformada Rápida de Fourier (FFT).
function [f, Mag] = fft_spectrum(x, fs)
    x = x(:);
    N = length(x);
    X = fft(x);
    % Magnitud del espectro de doble lado normalizado
    Mag2 = abs(X) / N;
    % Seleccionar solo la mitad positiva
    if mod(N, 2) == 0
        % N par: incluir componente de Nyquist
        Mag = Mag2(1:N/2+1);
        Mag(2:end-1) = 2 * Mag(2:end-1); % doblar intermedias
    else
        % N impar
        Mag = Mag2(1:(N+1)/2);
        Mag(2:end) = 2 * Mag(2:end);
    end
    % Vector de frecuencias correspondiente
    f = (0:length(Mag)-1)' * (fs / N);
end