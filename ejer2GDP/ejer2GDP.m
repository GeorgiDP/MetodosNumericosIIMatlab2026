clc
clear all

% Datos del problema
alpha = 15;          % alpha = numero de lista
a = 0;
b = alpha;

% Funcion a integrar
f = @(x) cos(x.^2).*exp(x/10);

% Numero de subintervalos (debe ser par y >= 100)
n = 200;
h = (b-a)/n;
x = a:h:b;           % x(1)=x0=a, x(2)=x1, ..., x(n+1)=xn=b

% Suma de los terminos con indice impar (x1,x3,...,x_{n-1})
suma_impares = 0;
for k = 1:2:n-1
    suma_impares = suma_impares + f(x(k+1));
end

% Suma de los terminos con indice par (x2,x4,...,x_{n-2})
suma_pares = 0;
for k = 2:2:n-2
    suma_pares = suma_pares + f(x(k+1));
end

% Formula de Simpson compuesta
I = (h/3) * ( f(x(1)) + 4*suma_impares + 2*suma_pares + f(x(end)) );

disp('Aproximacion de la integral mediante Simpson compuesta:')
disp(I)
