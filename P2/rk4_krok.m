function y = rk4_krok(f, t, y, h)
% Jeden krok RK4 (start dla AB4)

k1 = f(t, y);
k2 = f(t + h/2, y + h/2*k1);
k3 = f(t + h/2, y + h/2*k2);
k4 = f(t + h, y + h*k3);
y = y + h/6*(k1 + 2*k2 + 2*k3 + k4);
end
