clc; clear; close all
% --- Manipulador RRR con muñeca esférica (6 GDL) ---

%       theta   d       a       alpha
L1 = Link([0     0.2     0       pi/2]);    % 1: Base (vertical)
L2 = Link([0     0       0.2     0]);       % 2: Brazo (horizontal en X)
L3 = Link([0     0       0.2     0]);       % 3: Antebrazo (horizontal en X)

% --- Muñeca esférica ---
L4 = Link([0     0       0       -pi/2]);   % 4: 1ª rotación de muñeca
L5 = Link([0     0       0        pi/2]);   % 5: 2ª rotación de muñeca
L6 = Link([0     0.1     0       -pi/2]);   % 6: tramo final / efector

% --- Crear el robot completo ---
robot = SerialLink([L1 L2 L3 L4 L5 L6], 'name', 'RRR_con_muñeca_esferica');

% --- Configuración articular ---
q = [0 pi/4 -pi/6 pi/3 pi/4 pi/6];

% --- Graficar ---
figure
robot.plot(q, ...
    'workspace', [-0.6 0.6 -0.6 0.6 0 0.7], ...
    'scale', 0.8, ...
    'view', [30 25]);
title('Manipulador RRR con muñeca esférica (6 GDL)')
grid on