function du = fsis4GDP(t,u)
% Sistema de primer orden equivalente a:
%   y'' + 12 y' + 11 y = 25 sin(4t)
% u(1) = y, u(2) = y'
du = zeros(2,1);
du(1) = u(2);
du(2) = 25*sin(4*t) - 11*u(1) - 12*u(2);
end
