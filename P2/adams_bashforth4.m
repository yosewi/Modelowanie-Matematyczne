function [t, Y] = adams_bashforth4(f, y0, T, h)
% Metoda Adamsa-Bashfortha rzędu 4
% y_n = y_{n-1} + h/24*(55f_{n-1} - 59f_{n-2} + 37f_{n-3} - 9f_{n-4})
% f - prawa strona
% y0 - warunek początkowy
% T - koniec przedziału
% h - krok
% t - siatka czasu
% Y - rozwiązanie (NaN, jeśli się rozbiega)

t = siatka(T, h);
N = numel(t);
m = numel(y0);
Y = NaN(N, m);
F = NaN(N, m);

% wartości startowe y1, y2, y3 metodą RK4
Y(1, :) = y0';
for n = 1:min(3, N-1)
    Y(n+1, :) = rk4_krok(f, t(n), Y(n, :)', h)';
end
for n = 1:min(4, N)
    F(n, :) = f(t(n), Y(n, :)')';
end

for n = 5:N
    Y(n, :) = Y(n-1, :) + h/24*(55*F(n-1, :) - 59*F(n-2, :) + 37*F(n-3, :) - 9*F(n-4, :));
    if any(~isfinite(Y(n, :))) || max(abs(Y(n, :))) > 1e6
        Y(n:end, :) = NaN; % rozwiązanie się rozbiega
        return
    end
    F(n, :) = f(t(n), Y(n, :)')';
end
end
