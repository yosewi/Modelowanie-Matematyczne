function r = max_pierwiastek(a, b, hl)
% Największy moduł pierwiastka równania charakterystycznego
% (metoda stabilna, gdy r < 1)
% a, b - współczynniki metody
% hl - h*lambda

c = a + hl*b;
if abs(c(1)) < 1e-14
    r = Inf; % współczynnik przy najwyższej potędze równy 0
else
    r = max(abs(roots(c)));
end
end
