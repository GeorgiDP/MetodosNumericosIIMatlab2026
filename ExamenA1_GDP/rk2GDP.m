function [t,U] = rk2GDP(f,t0,tf,u0,n,alpha)
% Runge-Kutta de 2 etapas, orden 2, radio de A-estabilidad -2:
%   0  |
%   a  | a
%      | 1-1/(2a)   1/(2a)
% donde a = alpha (numero de lista)

h = (tf-t0)/n;
t = t0:h:tf;
U = zeros(length(u0),n+1);
U(:,1) = u0;

b1 = 1 - 1/(2*alpha);
b2 = 1/(2*alpha);

for i = 1:n
    k1 = f(t(i), U(:,i));
    k2 = f(t(i)+alpha*h, U(:,i)+alpha*h*k1);
    U(:,i+1) = U(:,i) + h*(b1*k1 + b2*k2);
end
end
