%Cinemática directa 3D - Robot cilíndrico modificado

close all
clear all
clc

% Parámetros propuestos (coherentes)
h = 0.1;  % [m]
l = 0.3;  % [m]

% Crear robot usando parámetros DH de la tabla
robot = SerialLink([
    Revolute('d', h, 'a', pi/2 ,'alpha',pi/2, 'offset', 0 , 'qlim', [-pi pi]), ...
    Prismatic('theta', 0, 'a', 0, 'alpha', 0, 'offset', l, 'qlim', [0 1])
], 'name', 'Robot RP');

% Mostrar configuración inicial
robot.plot([0 0])
T0 = robot.fkine([0 0]);
disp('Transformación inicial:')
disp(T0)

disp('Pulse una tecla para continuar')
pause()
close all

% Probar otra configuración
q1 = pi/4;
q2 = 0.5;
robot.plot([q1 q2])
T1 = robot.fkine([q1 q2]);
disp('Nueva transformación:')
disp(T1)

% Mostrar parámetros DH del robot
disp('Tabla DH del robot:')
robot.display

% Herramienta de enseñanza interactiva
robot.teach