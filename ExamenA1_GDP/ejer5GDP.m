clc
clear all

% EJERCICIO 5
% y'(t) = 4*cos(y(t)) + ln(z(t)^2)
% z'(t) = sin(z(t)) - y(t) - t
% y(-1) = alpha/10, z(-1) = -alpha/10,  t in [-1,3], n = 1000
% Metodo Predictor-Corrector AB2-AM2

alpha = 15;
t0 = -1; tf = 3;
n = 1000;
h = (tf-t0)/n;
t = t0:h:tf;

U = zeros(2,n+1);
U(:,1) = [alpha/10; -alpha/10];

% Primer paso (necesitamos u1) con el RK2 de 2 etapas dado (Nota 1)
[~,U1] = rk2GDP(@fsis5GDP,t(1),t(2),U(:,1),1,alpha);
U(:,2) = U1(:,2);

% Predictor-Corrector AB2-AM2
for i = 1:n-1
    fi   = fsis5GDP(t(i),   U(:,i));
    fi1  = fsis5GDP(t(i+1), U(:,i+1));

    % Predictor (Adams-Bashforth 2 pasos)
    Upred = U(:,i+1) + (h/2)*(3*fi1 - fi);

    % Corrector (Adams-Moulton 2 pasos)
    fpred = fsis5GDP(t(i+2), Upred);
    U(:,i+2) = U(:,i+1) + (h/12)*(5*fpred + 8*fi1 - fi);
end

y = U(1,:);
z = U(2,:);

figure
plot(t,y,'b-','LineWidth',1.5); hold on
plot(t,z,'r-','LineWidth',1.5)
xlabel('t')
legend('y(t)','z(t)','Location','best')
title('Solucion numerica AB2-AM2')
grid on

fprintf('Aproximacion de z(3): %.10f\n', z(end))
