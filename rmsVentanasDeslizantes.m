function [Vrms_vec, t_vec] = rmsVentanasDeslizantes(v, fs, ventana_ms)
    % rmsVentanasDeslizantes Calcula el valor RMS en ventanas móviles
    %   [Vrms_vec, t_vec] = rmsVentanasDeslizantes(v, fs, ventana_ms)
    %
    %   v: señal de entrada (vector)
    %   fs: frecuencia de muestreo [Hz]
    %   ventana_ms: tamaño de ventana en milisegundos
    %
    %   Vrms_vec: vector de valores RMS
    %   t_vec: vector de tiempos correspondientes a cada ventana

    % Convertir ventana a número de muestras
    N_ventana = round(fs * ventana_ms / 1000);

    % Inicializar
    N = length(v);
    Vrms_vec = zeros(1, N - N_ventana + 1);

    % Calcular RMS para cada ventana deslizante
    for i = 1:(N - N_ventana + 1)
        ventana = v(i:i + N_ventana - 1);
        Vrms_vec(i) = sqrt(mean(ventana.^2));
    end

    % Vector de tiempos centrado en la ventana
    t_vec = ((N_ventana/2):(N - N_ventana/2)) / fs;
end
