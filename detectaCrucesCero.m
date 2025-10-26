function [idxCruces, f] = detectaCrucesCero(t, x)
    % Detecta los cruces por cero y estima la frecuencia
    signo = sign(x);
    cambios = diff(signo);
    idxCruces = find(cambios ~= 0);  % cruces aproximados
    
    % Interpolación lineal para estimar el cruce exacto
    tCruce = zeros(size(idxCruces));
    for k = 1:length(idxCruces)
        i = idxCruces(k);
        t1 = t(i); t2 = t(i+1);
        x1 = x(i); x2 = x(i+1);
        % Interpolación: tiempo exacto donde x=0
        tCruce(k) = t1 - x1 * (t2 - t1) / (x2 - x1);
    end
    
    % Frecuencia estimada
    if length(tCruce) > 1
        Tmedio = mean(diff(tCruce));  % medio ciclo
        f = 1 / (2*Tmedio);
    else
        f = NaN;
    end

    % Gráfica
    figure;
    plot(t, x, 'b', 'LineWidth', 1.5); hold on;
    plot(tCruce, zeros(size(tCruce)), 'or', 'MarkerFaceColor', 'r');
    grid on;
    xlabel('Tiempo (s)');
    ylabel('Amplitud (V)');
    if isnan(f)
        title('Cruces por cero (no se puede estimar frecuencia)');
    else
        title('Cruces por cero');
    end
    legend('Señal', 'Cruces por cero','Location','best');
end
