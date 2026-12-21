function [t, Y] = euler_dwukrokowy(f, J, y0, T, h)
% Dwukrokowa niejawna metoda Eulera
% y_n = y_{n-2} + 2h*f(t_n, y_n), y_n liczone metodą Newtona
% f - prawa strona
% J - jakobian f
% y0 - warunek początkowy
% T - koniec przedziału
% h - krok
% t - siatka czasu
% Y - rozwiązanie

t = siatka(T, h);
N = numel(t);
m = numel(y0);
I = eye(m);
Y = NaN(N, m);
Y(1, :) = y0';
if N < 2, return, end

% wartość startowa y1 niejawną metodą Eulera
Y(2, :) = newton(@(y) y - y0 - h*f(t(2), y), @(y) I - h*J(t(2), y), y0)';

for n = 3:N
    yp = Y(n-2, :)'; % wartość sprzed dwóch kroków
    G = @(y) y - yp - 2*h*f(t(n), y);  % równanie do rozwiązania
    dG = @(y) I - 2*h*J(t(n), y); % jego jakobian
    Y(n, :) = newton(G, dG, Y(n-1, :)')'; % rozwiązujemy, startując z poprzedniej wartości
end
end
