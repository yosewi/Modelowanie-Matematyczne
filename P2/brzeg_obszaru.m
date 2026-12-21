function z = brzeg_obszaru(a, b, M)
% Brzeg obszaru stabilności metody
% h*lambda = -sum a_k e^{-jk*phi} / sum b_k e^{-jk*phi}
% a, b - współczynniki metody
% M - liczba punktów (domyślnie 2000)
% z - punkty brzegu

if nargin < 3, M = 2000; end
phi = linspace(0, 2*pi, M);
K = numel(a) - 1;
z = zeros(1, M);
for i = 1:M
    licznik = 0;
    mianownik = 0;
    for k = 0:K
        licznik = licznik + a(k+1)*exp(-1j*k*phi(i)); % suma a_k e^{-jkφ}
        mianownik = mianownik + b(k+1)*exp(-1j*k*phi(i)); % suma b_k e^{-jkφ}
    end
    z(i) = -licznik / mianownik; % punkt brzegu
end
end
