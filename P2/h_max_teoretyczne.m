function h = h_max_teoretyczne(a, b, lambda, h_gora)
% Największe h, dla którego wszystkie h*lambda są w obszarze stabilności
% a, b - współczynniki metody
% lambda - wartości własne jakobianu
% h_gora - do jakiego h szukamy (domyślnie 10)
% h - wynik (Inf, jeśli stabilna dla wszystkich h)

if nargin < 4, h_gora = 10; end

% bierzemy tylko wartości własne z Re < 0: gdzie Re >= 0, rozwiązanie
% dokładne samo nie maleje, więc nie wymagamy tego od metody
lambda = lambda(real(lambda) < -1e-10); % -1e-10: zera numeryczne traktujemy jak 0

% czy dla kroku h wszystkie wartości własne są stabilne
stabilna = @(h) all(arrayfun(@(l) max_pierwiastek(a, b, h*l), lambda) < 1 + 1e-9);

% przeszukiwanie z krokiem dh
dh = h_gora / 1000;
h_s = 0;
h_n = NaN;
for h = dh:dh:h_gora
    if stabilna(h)
        h_s = h;
    else
        h_n = h;
        break
    end
end
if isnan(h_n)
    h = Inf;
    return
end

% bisekcja
for k = 1:40
    h_sr = (h_s + h_n) / 2;
    if stabilna(h_sr), h_s = h_sr; else, h_n = h_sr; end
end
h = h_s;
end
