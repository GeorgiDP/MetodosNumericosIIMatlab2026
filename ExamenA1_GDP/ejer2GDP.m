clc
clear all

% EJERCICIO 2
% Aproximar, con 5 iteraciones de Romberg, la integral:
%   int_0^2 (x^2+1)/exp(x) dx

f = @(x) (x.^2+1)./exp(x);
a = 0;
b = 2;
n = 5;   % numero de iteraciones (filas de la tabla)

R = zeros(n,n);

% Columna 1: trapecios con 2^(k-1) subintervalos
for k = 1:n
    m = 2^(k-1);          % numero de subintervalos
    h = (b-a)/m;
    x = a:h:b;
    y = f(x);
    R(k,1) = h*( (y(1)+y(end))/2 + sum(y(2:end-1)) );
end

% Resto de columnas: extrapolacion de Richardson
for j = 2:n
    for k = j:n
        R(k,j) = (4^(j-1)*R(k,j-1) - R(k-1,j-1)) / (4^(j-1)-1);
    end
end

disp('Tabla de Romberg:')
disp(R)

fprintf('Aproximacion tras 5 iteraciones: %.10f\n', R(n,n))
