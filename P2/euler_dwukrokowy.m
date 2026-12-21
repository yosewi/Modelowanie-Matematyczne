function [t, Y] = euler_dwukrokowy(f, y0, T, h)
% Dwukrokowa niejawna metoda Eulera
% y_n = y_{n-2} + 2h*f(t_n, y_n), y_n liczone przez fsolve
% f - prawa strona
% y0 - warunek początkowy
% T - koniec przedziału
% h - krok
% t - siatka czasu
% Y - rozwiązanie

t = siatka(T, h);
N = numel(t);
m = numel(y0);
Y = NaN(N, m);
Y(1, :) = y0';
if N < 2, return, end

opcje = optimset('Display', 'off', 'TolFun', 1e-12, 'TolX', 1e-12);

% wartość startowa y1 niejawną metodą Eulera
Y(2, :) = fsolve(@(y) y - y0 - h*f(t(2), y), y0, opcje)';

for n = 3:N
    yp = Y(n-2, :)'; % wartość sprzed dwóch kroków
    G = @(y) y - yp - 2*h*f(t(n), y); % równanie do rozwiązania
    Y(n, :) = fsolve(G, Y(n-1, :)', opcje)'; % rozwiązujemy, startując z poprzedniej wartości
end
end
