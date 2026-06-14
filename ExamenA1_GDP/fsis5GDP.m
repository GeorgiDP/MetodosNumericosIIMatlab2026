function du = fsis5GDP(t,u)
% u(1) = y, u(2) = z
y = u(1);
z = u(2);
du = zeros(2,1);
du(1) = 4*cos(y) + log(z^2);
du(2) = sin(z) - y - t;
end
