function Y = rozwiazanie_wzorcowe(f, y0, t)
% Rozwiązanie wzorcowe (ode45, tolerancja 1e-12)
% f - prawa strona
% y0 - warunek początkowy
% t - chwile, w których chcemy wynik
% Y - rozwiązanie (wiersz = chwila)

opcje = odeset('RelTol', 1e-12, 'AbsTol', 1e-12);
[~, Y] = ode45(f, t, y0, opcje);
if numel(t) == 2 % dla 2 punktów ode45 zwraca wszystkie kroki
    Y = Y([1 end], :);
end
end
