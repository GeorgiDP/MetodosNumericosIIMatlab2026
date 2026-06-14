clc
clear all

% EJERCICIO 3
% Aproximar con 7 nodos:
%   int_{-1}^{1} (5x^3 - 6x^7 + 6) / sqrt(1-x^2) dx
%
% El peso w(x) = 1/sqrt(1-x^2) es el peso de Chebyshev (de primera
% especie), por lo que la cuadratura mas conveniente es la cuadratura
% de Gauss-Chebyshev:
%
%   int_{-1}^1 g(x)/sqrt(1-x^2) dx  ~  (pi/n) * sum_{k=1}^{n} g(x_k)
%
% con nodos  x_k = cos( (2k-1)*pi / (2n) ),  k = 1,...,n
% y todos los pesos iguales a pi/n.

g = @(x) 5*x.^3 - 6*x.^7 + 6;

% --- con 7 nodos ---
n = 7;
k = 1:n;
xk = cos((2*k-1)*pi/(2*n));
I7 = (pi/n)*sum(g(xk));
fprintf('Aproximacion con 7 nodos: %.10f\n', I7)

% --- con 4 nodos ---
n = 4;
k = 1:n;
xk = cos((2*k-1)*pi/(2*n));
I4 = (pi/n)*sum(g(xk));
fprintf('Aproximacion con 4 nodos: %.10f\n', I4)

% ¿Se obtiene el mismo valor?
% Si, ambas aproximaciones coinciden (y coinciden con el valor exacto
% 6*pi = 18.8495559...).
%
% ¿A que se debe?
% La cuadratura de Gauss-Chebyshev con n nodos es EXACTA para cualquier
% polinomio de grado <= 2n-1. El integrando g(x)=5x^3-6x^7+6 tiene grado
% 7. Con n=4 nodos, 2n-1 = 7, por lo que ya es exacta; con n=7 nodos,
% 2n-1 = 13, tambien es exacta. Como el polinomio tiene grado 7 <= 7 y
% <= 13, ambas cuadraturas integran el polinomio de forma EXACTA, y por
% eso dan el mismo resultado (no es una coincidencia numerica, es porque
% el grado del integrando no supera el grado de exactitud de ninguna de
% las dos formulas).
