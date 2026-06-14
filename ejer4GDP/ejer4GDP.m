clc
clear all

alpha = 15;   % numero de lista

%% (a) Runge-Kutta de 2 etapas y orden 2 (Nota 1), n = 100
a = 0;
b = 3;
n = 100;
h = (b-a)/n;
t = a:h:b;

Y = zeros(2,n+1);
Y(:,1) = [3;-1];   % y(0)=3, y'(0)=-1

% Coeficientes del RK2 de la Nota 1
b1 = 1 - 1/(2*alpha);
b2 = 1/(2*alpha);

for i = 1:n
    k1 = f4(t(i), Y(:,i));
    k2 = f4(t(i) + alpha*h, Y(:,i) + h*alpha*k1);
    Y(:,i+1) = Y(:,i) + h*(b1*k1 + b2*k2);
end

y_rk2 = Y(1,:);

figure
plot(t,y_rk2,'b-')
xlabel('t')
ylabel('y(t)')
title('Aproximacion de y(t) con RK2 (n=100)')

% ¿Es n = 100 apropiado?
% Los autovalores asociados a y''+15y'+14y=0 son las raices de
% r^2+15r+14=0, es decir r=-1 y r=-14. El radio de A-estabilidad
% de este RK2 es -2, por lo que se necesita h*|lambda| <= 2 para el
% autovalor mas restrictivo (lambda=-14):
%       h <= 2/14 = 0.1429
% Con n=100 se tiene h=0.03, que cumple sobradamente esa condicion,
% por lo que n = 100 es un valor apropiado (el metodo resulta estable
% y suficientemente preciso).

% Aproximacion de y(2.4)
idx24 = find(abs(t-2.4) < 1e-10);
disp('Aproximacion de y(2.4):')
disp(y_rk2(idx24))

%% (b) Solucion analitica con Matlab
syms y(tt)
Dy = diff(y,tt);
ecuacion = diff(y,tt,2) + 15*diff(y,tt) + 14*y == -12*cos(-3*tt);
condiciones = [y(0)==3, Dy(0)==-1];

ySol = dsolve(ecuacion,condiciones);
ySol = simplify(ySol);

y_exacta = double(subs(ySol,tt,t));

figure
plot(t,y_exacta,'r-',t,y_rk2,'b--')
xlabel('t')
ylabel('y(t)')
legend('Solucion exacta','Solucion aproximada (RK2)')
title('Comparacion solucion exacta vs aproximada')

%% (c) Error cometido en y(1.8)
idx18 = find(abs(t-1.8) < 1e-10);
error18 = abs(y_exacta(idx18) - y_rk2(idx18));

disp('Error cometido en y(1.8):')
disp(error18)

%% (d) Resolucion con una ode de Matlab
% El sistema es ligeramente rigido (cociente de autovalores 14/1=14),
% pero no lo suficiente como para necesitar un solver implicito.
% Usamos ode45 (metodo explicito de paso variable, adecuado aqui).
[t_ode,Y_ode] = ode45(@f4,[a b],[3;-1]);

figure
plot(t_ode,Y_ode(:,1),'g-')
xlabel('t')
ylabel('y(t)')
title('Solucion numerica con ode45')

disp('Numero de nodos utilizados por ode45:')
disp(length(t_ode))
