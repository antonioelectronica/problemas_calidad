% ANALYZE_HARMONICS  Identifica y cuantifica los armónicos de una señal.
function [harmonics, THD] = analyze_harmonics(x, fs, f0)
    % Asegurar formato columna
    x = x(:);
    N = length(x);
    % Transformada de Fourier
    X = fft(x);
    Mag = abs(X) / N;
    % Mitad positiva del espectro (normalizada y duplicada)
    if mod(N,2) == 0
        Mag = Mag(1:N/2+1);
        Mag(2:end-1) = 2*Mag(2:end-1);
    else
        Mag = Mag(1:(N+1)/2);
        Mag(2:end) = 2*Mag(2:end);
    end
    % Vector de frecuencias
    f = (0:length(Mag)-1)' * (fs / N);
    % Parámetros de análisis
    nH = 15;                % Nº de armónicos a analizar
    df = fs / N;            % Resolución de frecuencia
    % Inicializar vectores
    harmNum = (1:nH)';      % Nº de armónico
    harmFreq = harmNum * f0;
    harmMag = zeros(nH,1);
    % Buscar magnitud más cercana a cada armónico
    for n = 1:nH
        [~, idx] = min(abs(f - harmFreq(n)));  % índice más cercano
        harmFreq(n) = f(idx);                  % frecuencia exacta
        harmMag(n) = Mag(idx);                 % magnitud correspondiente
    end
    % Calcular THD
    V1 = harmMag(1);
    Vh = harmMag(2:end);
    THD = sqrt(sum(Vh.^2)) / V1 * 100;

    % Tabla de salida
    harmonics = table(harmNum, harmFreq, harmMag, ...
                      'VariableNames', {'Armónico','Frecuencia_Hz','Magnitud_V'});
end
