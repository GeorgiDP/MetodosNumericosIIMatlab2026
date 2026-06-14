function dY = f5(t,Y)
% Sistema del ejercicio 5
% Y(1) = y(t), Y(2) = z(t)
y = Y(1);
z = Y(2);
dY = [4*cos(y) + log(z^2);
      sin(z) - y - t];
end
