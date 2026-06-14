clc
clear all

% Integral a aproximar:
%   I = int_0^inf  (4t^5 - 7t^3 + 5t^2 - t - 1) / sqrt(t) * exp(-t) dt
%
% La integral tiene la forma  int_0^inf  g(t) * e^{-t} dt, con
%
%   g(t) = (4t^5 - 7t^3 + 5t^2 - t - 1) / sqrt(t)
%
% Como el intervalo es [0,+inf) y aparece el factor e^{-t}, la
% cuadratura mas conveniente es la de GAUSS-LAGUERRE (su peso es
% precisamente e^{-t} en [0,+inf)).
%
% g(t) NO es un polinomio (tiene el factor 1/sqrt(t)), por lo que la
% cuadratura de Gauss-Laguerre no puede ser exacta para ningun n.
% Elegimos por tanto un numero de nodos moderadamente grande, n = 15:
% con ese numero de nodos el resultado ya se estabiliza (si se toma
% n = 20 o n = 25 el valor obtenido apenas cambia en las primeras
% cifras decimales), por lo que n = 15 nodos son suficientes.

g = @(t) (4*t.^5 - 7*t.^3 + 5*t.^2 - t - 1)./sqrt(t);

n = 15;

% Construccion de la matriz de Jacobi asociada a los polinomios de
% Laguerre monicos. Su relacion de recurrencia es
%   a_k = 2k+1   (k = 0,...,n-1)
%   b_k = k^2    (k = 1,...,n-1)
k = (0:n-1)';
diagonal_ppal = 2*k + 1;
diagonal_sec  = (1:n-1)';

J = diag(diagonal_ppal) + diag(diagonal_sec,1) + diag(diagonal_sec,-1);

% Los nodos son los autovalores de J y los pesos se obtienen a partir
% de los autovectores normalizados (peso total = int_0^inf e^{-t}dt = 1)
[V,D] = eig(J);
nodos = diag(D);
[nodos,idx] = sort(nodos);
V = V(:,idx);

pesos = (V(1,:)').^2;

I = sum(pesos.*g(nodos));

disp('Aproximacion de la integral con cuadratura de Gauss-Laguerre (n=15):')
disp(I)
