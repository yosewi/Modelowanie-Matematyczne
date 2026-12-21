function r = modul_w_czasie(a, b, L, h)
% Największy moduł pierwiastka w każdej chwili dla kroku h
% (r < 1 - w tej chwili h*lambda jest w obszarze stabilności,
% NaN - w tej chwili wszystkie Re(lambda) >= 0, więc nie sprawdzamy)
% a, b - współczynniki metody
% L - wartości własne jakobianu (kolumna = chwila)
% h - krok
% r - największy moduł pierwiastka w każdej chwili

r = zeros(size(L, 2), 1);
for k = 1:size(L, 2)
    l = L(:, k);
    l = l(real(l) < -1e-10); % jak w h_max_teoretyczne
    if isempty(l)
        r(k) = NaN;
    else
        r(k) = max(arrayfun(@(x) max_pierwiastek(a, b, h*x), l));
    end
end
end
