
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                       Itinerario de Eléctrica                           %
%                    Problemas Calidad de Potencia                        %
%                        Universidad de Almería                           %
%                      Curso Académico 2025-2026                          %
%                                                                         %
% Autor: Antonio José González Fernández                                  %
% Autor: Francisco Carreño Rodríguez                                      %
% Grupo: 2                                                                %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



% =========================================================================
%  Práctica 1: Análisis en Dominio del Tiempo
% =========================================================================

%% Ejercicio 1.1 – Cálculo del valor RMS de una señal sinusoidal
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros
Vp = 325;        % Voltaje pico [V]
f = 50;          % Frecuencia [Hz]
fs = 1000;       % Frecuencia de muestreo [Hz]
T = 0.1;         % Duración [s]
t = 0:1/fs:T;    % Vector de tiempo
% Señal sinusoidal
v = Vp * sin(2*pi*f*t);
% Cálculo RMS
Vrms_calc = calculaRMS(v);
Vrms_teo  = Vp / sqrt(2);
error_pct = abs((Vrms_calc - Vrms_teo) / Vrms_teo) * 100;
% Resultados
fprintf('--- EJERCICIO 1.1 ---\n');
fprintf('Vrms calculado: %.4f V\n', Vrms_calc);
fprintf('Vrms teórico:   %.4f V\n', Vrms_teo);
fprintf('Error:          %.4f %%\n', error_pct);
clc; clear; close all;
% Parámetros
Vp = 325;        % Voltaje pico [V]
f = 50;          % Frecuencia [Hz]
fs = 1000;       % Frecuencia de muestreo [Hz]
T = 0.1;         % Duración [s]
t = 0:1/fs:T;    % Vector de tiempo
% Señal sinusoidal
v = Vp * sin(2*pi*f*t);
% Cálculo RMS
Vrms_calc = calculaRMS(v);
Vrms_teo  = Vp / sqrt(2);
error_pct = abs((Vrms_calc - Vrms_teo) / Vrms_teo) * 100;

% Resultados
fprintf('--- EJERCICIO 1.1 ---\n');
fprintf('Vrms calculado: %.4f V\n', Vrms_calc);
fprintf('Vrms teórico:   %.4f V\n', Vrms_teo);
fprintf('Error:          %.4f %%\n', error_pct);
figure;
plot(t, v, 'b', 'LineWidth', 1.5); hold on;
yline(Vrms_calc, 'r--', 'LineWidth', 2);
xlabel('Tiempo (s)');
ylabel('Voltaje (V)');
title('Señal sinusoidal y valor RMS');
grid on;
legend('Señal v(t)', 'Vrms calculado', 'Location','best');



%% Ejercicio 1.2 – Detección de cruces por cero y frecuencia
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros de la señal
Vp = 325;       % Voltaje pico [V]
f = 50;         % Frecuencia [Hz]
fs = 2000;      % Frecuencia de muestreo [Hz]
T = 0.1;        % Duración [s]
% Vector de tiempo
t = 0:1/fs:T;
% Señal sinusoidal
x = Vp * sin(2*pi*f*t);
% Llamar a la función
[idxCruces, f_detectada] = detectaCrucesCero(t, x);

% Mostrar resultados
fprintf('Frecuencia teórica: %.2f Hz\n', f);
fprintf('Frecuencia detectada: %.2f Hz\n', f_detectada);
fprintf('Error: %.2f %%\n', abs((f_detectada - f) / f) * 100);



%% Ejercicio 1.3 – RMS mediante ventanas deslizantes
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

fs = 2000; f = 50; A = 325;
t = 0:1/fs:0.2;
v = A * sin(2*pi*f*t);
[Vrms_vec, t_vec] = rmsVentanasDeslizantes(v, fs, 20);

figure('Name','RMS en Ventana Deslizante','NumberTitle','off');
plot(t_vec*1000, Vrms_vec, 'r', 'LineWidth', 1.5);
xlabel('Tiempo (ms)');
ylabel('Vrms (V)');
title('Cálculo del RMS con ventana deslizante (20 ms)');
grid on;



%% Ejercicio 1.4 – Detección de hueco de tensión
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros
fs = 2000;                % Frecuencia de muestreo [Hz]
f = 50;                   % Frecuencia de la red [Hz]
A = 325;                  % Amplitud pico [V]
T_total = 0.2;            % Duración total [s]
t = 0:1/fs:T_total;       % Vector de tiempo
ventana_ms = 20;          % Tamaño de ventana [ms]
% Hueco de tensión
t_inicio_hueco = 0.05;    % Inicio [s]
dur_hueco = 0.05;         % Duración [s]
t_fin_hueco = t_inicio_hueco + dur_hueco;
prof_hueco = 0.5;         % Profundidad relativa (50%)
v = A * sin(2*pi*f*t);
hueco = (t >= t_inicio_hueco) & (t < t_fin_hueco);
v(hueco) = prof_hueco * A * sin(2*pi*f*t(hueco));
% Cálculo del RMS deslizante
[Vrms_vec, t_vec] = rmsVentanasDeslizantes(v, fs, ventana_ms);

% Gráficas
figure('Name','Hueco de Tensión','NumberTitle','off');
subplot(2,1,1);
plot(t*1000, v, 'b', 'LineWidth', 1.2);
xlabel('Tiempo [ms]');
ylabel('Tensión [V]');
title('Señal con Hueco de Tensión');
grid on;
subplot(2,1,2);
plot(t_vec*1000, Vrms_vec, 'r', 'LineWidth', 1.2); hold on;
yline(230, 'k--', 'Nominal 230 V');
yline(207, 'm--', 'Límite -10%');
xlabel('Tiempo [ms]');
ylabel('Vrms [V]');
title('Vrms Deslizante (Ventana 20 ms)');
legend('Vrms','Nominal','Límite -10%','Location','best');
grid on;

% Análisis numérico
[Vrms_min, idx_min] = min(Vrms_vec);
t_min = t_vec(idx_min);
idx_recupera = find(Vrms_vec(idx_min:end) > 229, 1);
t_recupera = t_vec(idx_min + idx_recupera - 1);
bajo_limite = Vrms_vec < 207;
dur_bajo_limite = sum(bajo_limite) / fs;

% Resultados
fprintf('\n--- EJERCICIO 1.4 ---\n');
fprintf('Inicio del hueco:         %.1f ms\n', t_inicio_hueco*1000);
fprintf('Valor RMS mínimo:         %.2f V (%.1f ms)\n', Vrms_min, t_min*1000);
if ~isempty(t_recupera)
    fprintf('Recupera valor nominal en %.1f ms\n', t_recupera*1000);
else
    fprintf('No se recupera el valor nominal en el intervalo.\n');
end
fprintf('Supera -10%%:              %s\n', string(any(bajo_limite)));
fprintf('Tiempo bajo el límite:    %.2f ms\n', dur_bajo_limite*1000);



% =========================================================================
%  Práctica 2: Análisis en Dominio de Frecuencia
% =========================================================================

%% Ejercicio 2.1 - Análisis Espectral Básico
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros de la señal
fs = 2000;             % Frecuencia de muestreo [Hz]
T  = 1.0;              % Duración [s]
t  = (0:1/fs:T-1/fs)'; % Vector temporal
Vp = 325;              % Amplitud pico [V]
f0 = 50;               % Frecuencia de la señal [Hz]
% Señal temporal
x = Vp * sin(2*pi*f0*t);
% Cálculo del espectro usando la función
[f, Mag] = fft_spectrum(x, fs);
% Visualización
fmax = 500;                         % Mostrar hasta 500 Hz
idx = f <= fmax;

figure('Color','w');
stem(f(idx), Mag(idx), 'filled'); % Representa el espectro discreto (magnitud frente a frecuencia)
xlabel('Frecuencia (Hz)', 'FontSize', 12);
ylabel('Magnitud (V)', 'FontSize', 12);
title('Espectro de magnitudes de una señal sinusoidal de 50 Hz');
xlim([0 fmax]);
% Verificación
[peakMag, peakIdx] = max(Mag);
fprintf('Pico principal: %.2f V a %.1f Hz\n', peakMag, f(peakIdx));



%% Ejercicio 2.2 - Análisis de Armónicos
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros de la señal
fs = 2000;               % Frecuencia de muestreo [Hz]
T  = 1.0;                % Duración [s]
t  = (0:1/fs:T-1/fs)';   % Vector temporal
f0 = 50;                 % Frecuencia fundamental [Hz]
V1 = 325;                % Amplitud del fundamental [V pico]
V3 = 65;                 % Amplitud del 3er armónico [V pico]
V5 = 40;                 % Amplitud del 5º armónico [V pico]
% Generación de la señal compuesta
x = V1*sin(2*pi*f0*t) + V3*sin(2*pi*3*f0*t) + V5*sin(2*pi*5*f0*t);
% Análisis de armónicos
[harmonics, THD] = analyze_harmonics(x, fs, f0);
% Mostrar resultados en consola
disp('--- Análisis de Armónicos ---');
disp(harmonics);
fprintf('THD = %.2f %%\n', THD);
% Representación gráfica del espectro (hasta 500 Hz)
N = length(x);
X = fft(x);
Mag = abs(X)/N;
Mag = Mag(1:N/2+1);
Mag(2:end-1) = 2*Mag(2:end-1);
f = (0:length(Mag)-1)' * (fs/N);

figure('Color','w');
stem(f, Mag, 'filled'); grid on;
xlabel('Frecuencia (Hz)','FontSize',12);
ylabel('Magnitud (V)','FontSize',12);
title('Espectro de magnitudes con armónicos 3º y 5º');
xlim([0 500]);



%% Ejercicio 2.3 - Generar y Analizar Señal con Armónicos
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros de la señal
fs = 2000;              % Frecuencia de muestreo [Hz]
T  = 0.5;               % Duración de la señal [s]
t  = (0:1/fs:T-1/fs)';  % Vector temporal
f0 = 50;                % Frecuencia fundamental [Hz]
V1 = 325;               % Amplitud fundamental [V]
V3 = 0.15 * V1;         % 3er armónico (15% del fundamental)
V5 = 0.10 * V1;         % 5º armónico (10% del fundamental)
% Generación de la señal compuesta
x = V1*sin(2*pi*f0*t) + V3*sin(2*pi*3*f0*t) + V5*sin(2*pi*5*f0*t);

% Gráfica superior: Señal temporal (primeros 4 ciclos)
numCycles = 4;                          % número de ciclos a mostrar
t_max = numCycles / f0;                 % tiempo correspondiente [s]
idx = t <= t_max;                       % índices hasta 4 ciclos
figure('Color','w','Position',[100 100 800 600])
subplot(2,1,1)
plot(t(idx)*1000, x(idx), 'b','LineWidth',1.2)
grid on
xlabel('Tiempo (ms)','FontSize',12)
ylabel('Voltaje (V)','FontSize',12)
title('Señal temporal con armónicos 3º y 5º')
xlim([0 t_max*1000])

% Análisis de armónicos (primeros 10)
nH = 10;                                % primeros 10 armónicos
[harmonics, THD] = analyze_harmonics(x, fs, f0);
% Filtrar solo los 10 primeros
harmonics10 = harmonics(1:nH, :);
% Calcular porcentaje respecto al fundamental
V1_meas = harmonics10.Magnitud_V(1);
harmonics10.Porcentaje = 100 * harmonics10.Magnitud_V / V1_meas;

% Gráfica inferior: Barras de magnitud armónica
subplot(2,1,2)
bar(harmonics10.("Armónico"), harmonics10.("Magnitud_V"), 0.5, 'FaceColor',[0.2 0.5 0.9])
grid on
xlabel('Número de Armónico','FontSize',12)
ylabel('Magnitud (V)','FontSize',12)
title('Espectro de armónicos (1º a 10º)')
xlim([0 11])

% Mostrar THD en título o anotación
txt = sprintf('THD = %.2f%% (Teórico ≈ 18%%)', THD);
text(6, max(harmonics10.Magnitud_V)*0.8, txt, 'FontSize',11, 'FontWeight','bold');

% Mostrar tabla de resultados
disp('--- Análisis de los primeros 10 armónicos ---')
disp(harmonics10(:, {'Armónico','Magnitud_V','Porcentaje'}))
fprintf('THD medido = %.2f %% (Teórico ≈ 18 %%)\n', THD);



%% Ejercicio 2.4 - Comparar Diferentes Cargas
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% Parámetros de muestreo
fs = 2000;              % Frecuencia de muestreo [Hz]
T  = 0.5;               % Duración [s]
t  = (0:1/fs:T-1/fs)';  % Vector temporal
f0 = 50;                % Frecuencia fundamental [Hz]

% Carga 1: Lineal (solo fundamental)
V1 = 325;
V3 = 0; 
V5 = 0;
V7 = 0;
x_lineal = V1*sin(2*pi*f0*t) + V3*sin(2*pi*3*f0*t) + ...
            V5*sin(2*pi*5*f0*t) + V7*sin(2*pi*7*f0*t);
% Carga 2: Distorsión moderada (10% y 5%)
V1 = 325;
V3 = 0.10*V1; 
V5 = 0.05*V1;
V7 = 0;
x_moderada = V1*sin(2*pi*f0*t) + V3*sin(2*pi*3*f0*t) + ...
              V5*sin(2*pi*5*f0*t) + V7*sin(2*pi*7*f0*t);
% Carga 3: Alta distorsión (25%, 15%, 10%)
V1 = 325;
V3 = 0.25*V1; 
V5 = 0.15*V1;
V7 = 0.10*V1;
x_alta = V1*sin(2*pi*f0*t) + V3*sin(2*pi*3*f0*t) + ...
          V5*sin(2*pi*5*f0*t) + V7*sin(2*pi*7*f0*t);

% Análisis armónico con la función analyze_harmonics(x, fs, f0)
nH = 10;  % analizamos los primeros 10 armónicos
[h_lineal,  THD_lineal]  = analyze_harmonics(x_lineal,  fs, f0);
[h_moderada,THD_moderada]= analyze_harmonics(x_moderada,fs, f0);
[h_alta,    THD_alta]    = analyze_harmonics(x_alta,    fs, f0);
% Reducimos a los primeros 10 armónicos
h_lineal   = h_lineal(1:nH,:);
h_moderada = h_moderada(1:nH,:);
h_alta     = h_alta(1:nH,:);
% Calculamos porcentajes respecto al fundamental medido
V1_lineal   = h_lineal.Magnitud_V(1);
V1_moderada = h_moderada.Magnitud_V(1);
V1_alta     = h_alta.Magnitud_V(1);
h_lineal.Porcentaje   = 100*h_lineal.Magnitud_V/V1_lineal;
h_moderada.Porcentaje = 100*h_moderada.Magnitud_V/V1_moderada;
h_alta.Porcentaje     = 100*h_alta.Magnitud_V/V1_alta;

% THD teóricos dados por el enunciado
THD_teo_lineal   = 0;
THD_teo_moderada = sqrt(0.10^2 + 0.05^2)*100;   % 11.18 %
THD_teo_alta     = sqrt(0.25^2 + 0.15^2 + 0.10^2)*100; % 30.41 %
% Tabla comparativa de THD
resultados = table( ...
    ["Carga Lineal"; "Distorsión Moderada"; "Alta Distorsión"], ...
    [THD_lineal; THD_moderada; THD_alta], ...
    [THD_teo_lineal; THD_teo_moderada; THD_teo_alta], ...
    [THD_lineal>8; THD_moderada>8; THD_alta>8], ...
    'VariableNames', {'TipoCarga','THD_medido_%','THD_teórico_%','Supera_8%'});
disp('--- COMPARATIVA DE THD ENTRE CARGAS ---');
disp(resultados);

% Visualización de espectros
figure('Color','w','Position',[100 100 900 700])
subplot(3,1,1)
bar(h_lineal.("Armónico"), h_lineal.("Magnitud_V"), 0.5, 'FaceColor',[0.3 0.6 0.9])
grid on
title(sprintf('Carga Lineal  (THD = %.2f%%)', THD_lineal))
xlabel('Número de Armónico'); ylabel('Magnitud (V)');
xlim([0 nH+1])
subplot(3,1,2)
bar(h_moderada.("Armónico"), h_moderada.("Magnitud_V"), 0.5, 'FaceColor',[0.2 0.8 0.4])
grid on
title(sprintf('Distorsión Moderada  (THD = %.2f%%)', THD_moderada))
xlabel('Número de Armónico'); ylabel('Magnitud (V)');
xlim([0 nH+1])
subplot(3,1,3)
bar(h_alta.("Armónico"), h_alta.("Magnitud_V"), 0.5, 'FaceColor',[0.9 0.4 0.3])
grid on
title(sprintf('Alta Distorsión  (THD = %.2f%%)', THD_alta))
xlabel('Número de Armónico'); ylabel('Magnitud (V)');
xlim([0 nH+1])
sgtitle('Comparativa de espectros armónicos de tres tipos de carga')

% Visualización de señales temporales
t_max = 4 / f0; % primeros 4 ciclos (80 ms)
idx = t <= t_max;
figure('Color','w','Position',[150 150 800 400])
plot(t(idx)*1000, x_lineal(idx), 'b', 'LineWidth',1.2); hold on;
plot(t(idx)*1000, x_moderada(idx), 'g', 'LineWidth',1.2);
plot(t(idx)*1000, x_alta(idx), 'r', 'LineWidth',1.2);
xlabel('Tiempo (ms)'); ylabel('Voltaje (V)');
title('Comparación de formas de onda (primeros 4 ciclos)');
%legend('Lineal','Distorsión Moderada','Alta Distorsión','Location','best');
grid on;

% Aálisis
fprintf('\nAnálisis normativo (límite THD = 8%%):\n');
fprintf(' - Carga Lineal: %.2f%% → Cumple\n', THD_lineal);
fprintf(' - Distorsión Moderada: %.2f%% → Supera límite\n', THD_moderada);
fprintf(' - Alta Distorsión: %.2f%% → Supera límite claramente\n', THD_alta);



% =========================================================================
%%  Ejercicio de Evaluación Grupo 2: Variador de Frecuencia en Sistema HVAC
% =========================================================================
clc; clear all; close all;     % Limpia la consola, variables y cierra todas las figuras

% VariadorHVAC.m
% Genera señal con armónicos típicos, calcula espectro, THD y contribuciones

% Parámetros
fs = 5000;          % frecuencia de muestreo [Hz] (suficiente para hasta 11º armónico)
dur = 1.0;          % duración [s]
t = 0:1/fs:dur-1/fs;
f1 = 50;            % frecuencia fundamental [Hz]
A1 = 325;           % amplitud pico del fundamental [V]

% Armónicos (amplitud en % del fundamental)
A5 = 0.18 * A1;     % 5º armónico (250 Hz)
A7 = 0.12 * A1;     % 7º armónico (350 Hz)
A11 = 0.07 * A1;    % 11º armónico (550 Hz)

% Generar señal compuesta (solo senoidales impares especificados)
x = A1*sin(2*pi*f1*t) + ...
    A5*sin(2*pi*5*f1*t) + ...
    A7*sin(2*pi*7*f1*t) + ...
    A11*sin(2*pi*11*f1*t);



% --- Espectro (FFT) ---
N = length(x);
w = hann(N)';              % ventana Hann para reducir leakage
X = fft(x .* w, N);
f = (0:N-1)*(fs/N);
% Tomamos solo hasta Nyquist
half = 1:round(N/2);
mag = abs(X(half))*(2/N);  % factor 2/N porventana y simetría
freqs = f(half);

% Plots: señal temporal y espectro
figure('Name','Señal y Espectro','NumberTitle','off','Position',[100 100 900 600]);
subplot(2,1,1)
plot(t, x, 'LineWidth', 1)
xlabel('Tiempo [s]'); ylabel('V_{pico} [V]');
title('Señal compuesta (fundamental + armónicos)');
grid on

subplot(2,1,2)
stem(freqs, mag, 'Marker','none'); hold on
xlim([0 1000])
xlabel('Frecuencia [Hz]'); ylabel('Amplitud pico [V]');
title('Espectro (FFT windowed)');
grid on

% --- Extracción de amplitudes en las frecuencias armónicas esperadas ---
harmonics = [1 5 7 11];
freq_h = harmonics * f1;
Vpk = zeros(size(harmonics));
for k = 1:length(freq_h)
    % buscar índice de la frecuencia más cercana
    [~, idx] = min(abs(freqs - freq_h(k)));
    % sumar alrededor del pico (bins cercanos) para mitigar leakage
    bins = max(idx-1,1):min(idx+1,length(mag));
    Vpk(k) = mean(mag(bins));   % aproximación de amplitud pico
end

% Vpk(1) es el fundamental, Vpk(2) 5º, etc.
V1_est = Vpk(1);
V5_est = Vpk(2);
V7_est = Vpk(3);
V11_est = Vpk(4);

% --- Cálculo THD ---
% THD definido como sqrt(sum(Vn^2 for n>1))/V1  (usando amplitudes pico)
THD = sqrt(sum(Vpk(2:end).^2)) / V1_est;
THD_percent = THD * 100;

% Comparar con límite del 8%
limite = 8;  % %
excede = THD_percent > limite;

% %%% Porcentaje de contribución de cada armónico a la distorsión (energía)
energia_arm = Vpk(2:end).^2;
energia_total = sum(energia_arm);
contrib_percent = (energia_arm / energia_total) * 100;  % vector para 5,7,11

% Mostrar resultados
fprintf('--- RESULTADOS NUMÉRICOS ---\n');
fprintf('Amplitud pico estimada (fundamental): %.2f V\n', V1_est);
fprintf('Amplitud pico estimada (5º - 250 Hz): %.2f V\n', V5_est);
fprintf('Amplitud pico estimada (7º - 350 Hz): %.2f V\n', V7_est);
fprintf('Amplitud pico estimada (11º - 550 Hz): %.2f V\n', V11_est);
fprintf('THD = %.2f %%\n', THD_percent);
if excede
    fprintf('-> THD supera el límite del %.1f %% (exceso = %.2f %%).\n', limite, THD_percent - limite);
else
    fprintf('-> THD dentro del límite del %.1f %%.\n', limite);
end
fprintf('Contribuciones a la distorsión (energía): 5º: %.2f %%, 7º: %.2f %%, 11º: %.2f %%\n', ...
    contrib_percent(1), contrib_percent(2), contrib_percent(3));
