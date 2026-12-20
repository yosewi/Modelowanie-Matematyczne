function r = max_pierwiastek(a, b, hl)
% Największy moduł pierwiastka równania charakterystycznego, r < 1 = stabilnie
% a, b - współczynniki metody
% hl - h*lambda

c = a + hl*b;
if abs(c(1)) < 1e-14
    r = Inf; % pierwiastek w nieskończoności
else
    r = max(abs(roots(c)));
end
end
