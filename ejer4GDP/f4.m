function dY = f4(t,Y)
% Sistema equivalente a y'' + 15y' + 14y = -12cos(-3t)
% Y(1) = y,  Y(2) = y'
dY = zeros(2,1);
dY(1) = Y(2);
dY(2) = -12*cos(3*t) - 14*Y(1) - 15*Y(2);
end
