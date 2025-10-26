function Vrms = calculaRMS(v)
    % calculaRMS Calcula el valor RMS de una señal
    %   Vrms = calculaRMS(v)
    %   v: vector con los valores de la señal
    %   Vrms: valor eficaz (RMS) de la señal

    N = length(v);           % Número de muestras
    Vrms = sqrt(sum(v.^2) / N);
end
