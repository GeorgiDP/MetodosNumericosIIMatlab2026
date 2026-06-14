clc
clear all

% ---------------------------------------------------------------
% COMENTARIO PEDIDO EN EL EJERCICIO 1
% ---------------------------------------------------------------
%
% El error esta en el archivo richard.m, en la linea 6:
%
%       d = (2*M2 - M1) / 1;
%
% Justificacion:
% El metodo de diferencias centradas tiene un error de la forma
%
%   f'(c) - M(h) = c1*h^2 + c2*h^4 + c3*h^6 + ...
%
% es decir, es un metodo de ORDEN 2 (el primer termino del error es
% proporcional a h^2). La extrapolacion de Richardson sirve para
% eliminar ese primer termino del error cuando se combinan dos
% aproximaciones, una con paso h y otra con paso h/2. Para un metodo
% de orden 2, la combinacion correcta es:
%
%   D = (4*M(h/2) - M(h)) / 3
%
% (se obtiene escribiendo M(h) = D + c1*h^2 + ... y
%  M(h/2) = D + c1*(h/2)^2 + ... y eliminando el termino c1*h^2).
%
% En el codigo, en cambio, se usa la formula
%
%   d = (2*M2 - M1) / 1
%
% que corresponde a la extrapolacion adecuada para un metodo de
% ORDEN 1, no de orden 2. Como nuestro metodo es de orden 2, esa
% combinacion no cancela el termino c1*h^2 del error, por lo que
% el resultado de richard.m no mejora correctamente la precision
% de metodo.m (de hecho puede dar un valor con un error similar o
% incluso mayor).
%
% Como lo arreglaria:
% Cambiar la linea 6 de richard.m por:
%
%       d = (4*M2 - M1) / 3;
%
% ---------------------------------------------------------------

% Comprobacion numerica con un ejemplo:
f = @(x) sin(x);
c = pi/4;
h = 0.1;

disp('Aproximacion con metodo.m:')
disp(metodo(f,c,h))

disp('Aproximacion con richard.m (formula con el error):')
disp(richard(f,c,h))

disp('Valor exacto de f''(c) = cos(c):')
disp(cos(c))
