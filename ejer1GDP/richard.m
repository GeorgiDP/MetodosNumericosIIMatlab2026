function d = richard(f,c,h)
% Extrapolacion de Richardson para el metodo "metodo.m"
% (metodo de orden 2 -> resultado extrapolado de orden 4)
M1 = metodo(f,c,h);
M2 = metodo(f,c,h/2);
d = (2*M2 - M1) / 1;   % <-- LINEA CON ERROR (linea 6)
end
