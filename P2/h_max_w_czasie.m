function [t, hm, L] = h_max_w_czasie(u, a, b, N)
% Maksymalny stabilny krok w każdej chwili trajektorii
% u - układ (a.m albo b.m)
% a, b - współczynniki metody
% N - liczba chwil na [0, u.T]
% t - chwile
% hm - h_max w każdej chwili (Inf, jeśli większe niż 3)
% L - wartości własne jakobianu (kolumna = chwila)

t = linspace(0, u.T, N)';
Y = rozwiazanie_wzorcowe(u.f, u.y0, t);
L = zeros(numel(u.y0), N);
hm = zeros(N, 1);
for k = 1:N
    L(:, k) = eig(u.J(t(k), Y(k, :)')); % jakobian w punkcie trajektorii
    hm(k) = h_max_teoretyczne(a, b, L(:, k), 3);
end
end
