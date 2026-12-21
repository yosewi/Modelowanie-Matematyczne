function [bledy, rzad] = badanie_dokladnosci(metoda, f, y0, T, kroki)
% Błąd metody dla różnych h i rząd
% metoda - funkcja @(T, h) zwracająca [t, Y]
% f - prawa strona
% y0 - warunek początkowy
% T - długość przedziału
% kroki - wektor kroków h
% bledy - błąd maksymalny dla każdego h
% rzad - nachylenie prostej log(błąd) od log(h)

bledy = zeros(size(kroki));
for i = 1:numel(kroki)
    [t, Y] = metoda(T, kroki(i));
    Y_wz = rozwiazanie_wzorcowe(f, y0, t);
    bledy(i) = max(max(abs(Y - Y_wz)));
end
wsp = polyfit(log(kroki), log(bledy), 1);
rzad = wsp(1);
end
