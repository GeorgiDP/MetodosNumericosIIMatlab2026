clc
clear all

alpha = 15;   % numero de lista

a = -1;
b = 1;
n = 1000;
h = (b-a)/n;
t = a:h:b;

Y = zeros(2,n+1);
Y(:,1) = [alpha/10; -alpha/10];   % y(-1)=alpha/10, z(-1)=-alpha/10

% El metodo AB2-AM2 necesita DOS valores iniciales (y0,y1).
% Para obtener y1 usamos el RK2 de la Nota 1 (un solo paso).
b1 = 1 - 1/(2*alpha);
b2 = 1/(2*alpha);

k1 = f5(t(1),Y(:,1));
k2 = f5(t(1) + alpha*h, Y(:,1) + h*alpha*k1);
Y(:,2) = Y(:,1) + h*(b1*k1 + b2*k2);

% Evaluaciones de f en los dos primeros nodos
f_ant = f5(t(1),Y(:,1));   % f_n
f_act = f5(t(2),Y(:,2));   % f_{n+1}

for i = 1:n-1
    % Predictor: Adams-Bashforth de 2 pasos
    Yp = Y(:,i+1) + (h/2)*(3*f_act - f_ant);

    % Corrector: Adams-Moulton de 2 pasos
    f_pred = f5(t(i+2),Yp);
    Y(:,i+2) = Y(:,i+1) + (h/12)*(5*f_pred + 8*f_act - f_ant);

    % Actualizamos las evaluaciones de f para el siguiente paso
    f_ant = f_act;
    f_act = f5(t(i+2),Y(:,i+2));
end

figure
plot(t,Y(1,:),'b-')
xlabel('t')
ylabel('y(t)')
title('Solucion numerica y(t) con AB2-AM2')

figure
plot(t,Y(2,:),'r-')
xlabel('t')
ylabel('z(t)')
title('Solucion numerica z(t) con AB2-AM2')

disp('Aproximacion de z(1):')
disp(Y(2,end))
