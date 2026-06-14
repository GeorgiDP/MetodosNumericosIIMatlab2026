clc
clear all

% EJERCICIO 4
% y''(t) + 12 y'(t) + 11 y(t) = 25 sin(4t),  t in [0,2]
% y(0) = 5, y'(0) = -2
% alpha = 15 (numero de lista)

alpha = 15;
t0 = 0; tf = 2;
u0 = [5; -2];   % u0(1)=y(0), u0(2)=y'(0)

%% (a) Runge-Kutta de 2 etapas, orden 2, n = 100
n = 100;
[t,U] = rk2GDP(@fsis4GDP,t0,tf,u0,n,alpha);
y_rk2 = U(1,:);

figure
plot(t,y_rk2,'b-','LineWidth',1.5)
xlabel('t'); ylabel('y(t)')
title('Aproximacion de y(t) con RK2 (n=100)')
grid on

% Aproximacion de y(1.2): como h = 0.02, t=1.2 es un nodo (1.2/0.02=60)
idx12 = round(1.2/((tf-t0)/n)) + 1;
fprintf('Aproximacion de y(1.2) con RK2 (n=100): %.6f\n', y_rk2(idx12))

% ¿Es n=100 apropiado?
% Los autovalores de la matriz del sistema (y''+12y'+11y=0 -> r^2+12r+11=0)
% son r=-1 y r=-11. La funcion de estabilidad de este RK2 es
% R(z)=1+z+z^2/2, cuyo intervalo de A-estabilidad real es (-2,0).
% Para que h*r este dentro de ese intervalo con r=-11 necesitamos
% h < 2/11 ~ 0.1818. Con n=100, h=0.02, por lo que h*(-11)=-0.22, que SI
% esta dentro de (-2,0): el metodo es estable. Ademas h=0.02 es bastante
% pequeño, por lo que el error de truncamiento (O(h^2)) es muy pequeño.
% CONCLUSION: n=100 es mas que apropiado (de hecho, con n=15 ya bastaria
% para la estabilidad, pero n=100 da ademas buena precision).

%% (b) Solucion analitica con Matlab (simbolico) y comparacion grafica
syms ysym(tt)
Dy = diff(ysym,tt);
D2y = diff(ysym,tt,2);
sol = dsolve(D2y + 12*Dy + 11*ysym == 25*sin(4*tt), ysym(0)==5, Dy(0)==-2);
yexacta = matlabFunction(sol);

y_exacta_vec = yexacta(t);

figure
plot(t,y_exacta_vec,'r-','LineWidth',2); hold on
plot(t,y_rk2,'b--','LineWidth',1.5)
xlabel('t'); ylabel('y(t)')
legend('Solucion exacta','Aproximacion RK2','Location','best')
title('Solucion exacta vs aproximacion RK2')
grid on

%% (c) Error en y(1.5)
idx15 = round(1.5/((tf-t0)/n)) + 1;
error15 = abs(yexacta(1.5) - y_rk2(idx15));
fprintf('Error en y(1.5): %.10e\n', error15)

%% (d) Resolucion con una ode de Matlab
% El sistema NO es muy rigido (cociente de autovalores 11/1 = 11), por
% lo que usamos ode45 (metodo explicito, adecuado para problemas no
% rigidos).
[tode,Uode] = ode45(@fsis4GDP,[t0 tf],u0);

figure
plot(t,y_rk2,'b--','LineWidth',1.5); hold on
plot(tode,Uode(:,1),'g-','LineWidth',1.5)
xlabel('t'); ylabel('y(t)')
legend('RK2 (n=100)','ode45','Location','best')
title('Comparacion RK2 vs ode45')
grid on

fprintf('Numero de nodos utilizados por ode45: %d\n', length(tode))
