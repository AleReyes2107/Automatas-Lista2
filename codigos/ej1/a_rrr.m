clc
clear all
close all

syms q1 q2 q3 l1 l2 l3

DH = @(a, alpha, d, theta) [cos(theta) -sin(theta)*cos(alpha)  sin(theta)*sin(alpha) a*cos(theta);
                            sin(theta)  cos(theta)*cos(alpha) -cos(theta)*sin(alpha) a*sin(theta);
                            0            sin(alpha)             cos(alpha)            d;
                            0            0                      0                     1];

% Definición de cada matriz:
A1 = DH(l1, 0, 0, q1);
A2 = DH(l2, 0, 0, q2);
A3 = DH(l3, 0, 0, q3);

% Mostrar resultados
disp('Matriz A1 = '); disp(simplify(A1));
disp('Matriz A2 = '); disp(simplify(A2));
disp('Matriz A3 = '); disp(simplify(A3));

T03 = simplify(A1 * A2 * A3);
disp('Matriz de transformación total T0_3 = ');
disp(T03);

% Robot RRR (figura a)
L1 = 2.5;
L2 = 1.5;
L3 = 2;

% Definición de los eslabones

L(1) = Link('d', 0, 'a', L1, 'alpha', 0);   % Eslabón 1
L(2) = Link('d', 0, 'a', L2, 'alpha', 0);   % Eslabón 2
L(3) = Link('d', 0, 'a', L3, 'alpha', 0);   % Eslabón 3

RRR = SerialLink(L, 'name', 'RRR');

% Tabla DH
RRR.display()

% Cinemática directa (FK)
q = [pi/2 pi/4 pi/3];

T = RRR.fkine(q)

disp('Matriz T_03 = ')
disp(T)

figure, RRR.plot(q)

title('Robot RRR (Problema a)')