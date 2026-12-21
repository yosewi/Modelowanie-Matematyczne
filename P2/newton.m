function y = newton(G, dG, y, tol, maxit)
% Metoda Newtona dla G(y) = 0
% G - funkcja G(y)
% dG - jakobian G
% y - punkt startowy
% tol - tolerancja (domyślnie 1e-12)
% maxit - maksymalna liczba iteracji (domyślnie 50)

if nargin < 4, tol = 1e-12; end
if nargin < 5, maxit = 50; end

for k = 1:maxit
    dy = -dG(y) \ G(y);
    y = y + dy;
    if norm(dy) <= tol * (1 + norm(y))
        return
    end
end
end
