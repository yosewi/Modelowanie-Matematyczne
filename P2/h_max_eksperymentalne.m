function h = h_max_eksperymentalne(metoda, T, h_start, dh, granica, h_gora)
% Największe h, przy którym rozwiązanie pozostaje ograniczone
% metoda - funkcja @(T, h) zwracająca [t, Y]
% T - długość przedziału
% h_start - krok początkowy
% dh - co ile zwiększamy krok
% granica - jeśli max|y| ją przekroczy, rozwiązanie uznajemy za rozbieżne
% h_gora - do jakiego h szukamy (domyślnie 10)
% h - wynik (Inf, jeśli stabilna dla wszystkich h)

if nargin < 6, h_gora = 10; end

stabilna = @(h) czy_ograniczone(metoda, T, h, granica);

% przeszukiwanie z krokiem dh
h_s = h_start;
h_n = h_s + dh;
while stabilna(h_n)
    h_s = h_n;
    h_n = h_n + dh;
    if h_n > h_gora
        h = Inf;
        return
    end
end

% bisekcja
for k = 1:20
    h_sr = (h_s + h_n) / 2;
    if stabilna(h_sr), h_s = h_sr; else, h_n = h_sr; end
end
h = h_s;
end

function ok = czy_ograniczone(metoda, T, h, granica)
[~, Y] = metoda(T, h);
ok = all(isfinite(Y(:))) && max(abs(Y(:))) < granica;
end
