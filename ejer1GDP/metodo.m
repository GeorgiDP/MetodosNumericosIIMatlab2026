function d = metodo(f,c,h)
% Aproxima f'(c) mediante el metodo de diferencias centradas
d = (f(c+h) - f(c-h)) / (2*h);
end
