clc
clear all

% EJERCICIO 1
%
% IMPORTANTE: como no se nos ha proporcionado el contenido exacto de
% metodo.m y richard.m, aqui se explica QUE TIPO DE ERROR es el tipico
% en este ejercicio y COMO LOCALIZARLO Y CORREGIRLO en tus archivos.
% Cuando abras tus metodo.m y richard.m, busca la linea que coincida
% con la explicacion y corrigela del mismo modo.
%
% El metodo dado es la formula de diferencias centradas:
%   f'(c) = (f(c+h)-f(c-h))/(2h) + c1*h^2 + c2*h^4 + ...
% Es decir, el ERROR es de orden O(h^2) (el primer termino del error
% que aparece es c1*h^2).
%
% --- metodo.m ---
% Debe devolver exactamente:
%   d = (f(c+h) - f(c-h)) / (2*h);
% Errores tipicos en metodo.m:
%   - Escribir (f(c+h)-f(c-h))/h   (falta dividir por 2)        -> MAL
%   - Escribir (f(c+h)+f(c-h))/(2*h) (signo + en vez de -)       -> MAL
% La correccion es asegurarse de que la formula sea EXACTAMENTE
%   (f(c+h)-f(c-h))/(2*h)
%
% --- richard.m ---
% La extrapolacion de Richardson combina dos aproximaciones del metodo,
% una con paso h y otra con paso h/2, para CANCELAR el termino de error
% c1*h^2. Como el error es O(h^2), al pasar de h a h/2 el error se divide
% por 2^2 = 4. La formula correcta de Richardson es:
%
%   R = (4*metodo(f,c,h/2) - metodo(f,c,h)) / (4-1)
%     = (4*metodo(f,c,h/2) - metodo(f,c,h)) / 3
%
% El error tipico en richard.m es usar el factor equivocado, por ejemplo:
%   R = (2*metodo(f,c,h/2) - metodo(f,c,h)) / (2-1)     -> MAL
%   (ese factor 2 corresponderia a un metodo con error O(h), no O(h^2))
%
% CONCLUSION (para escribir como comentario en tu copia real de richard.m,
% en la linea donde aparezca el "2" o el "1" del denominador):
% "El error esta en esta linea: se usa el factor 2 (y/o el denominador 1)
%  en lugar de 4 (y/o el denominador 3). Como el metodo tiene error
%  O(h^2), al reducir el paso a la mitad el error se divide entre 4, por
%  lo que el coeficiente correcto de Richardson es (4*d_(h/2) - d_h)/3 y
%  no (2*d_(h/2) - d_h)/1."
