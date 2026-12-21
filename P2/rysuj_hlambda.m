function rysuj_hlambda(a, b, L, h, re_zakres, im_zakres, tytul)
% Punkty h*lambda(t) z całej trajektorii na tle obszaru stabilności
% zielone - w obszarze, czerwone - poza obszarem,
% szare - Re(lambda) >= 0 (rozwiązanie samo nie maleje, nie sprawdzamy)
% a, b - współczynniki metody
% L - wartości własne jakobianu (kolumna = chwila)
% h - krok
% re_zakres, im_zakres - zakresy osi
% tytul - tytuł wykresu

rysuj_obszar_stabilnosci(a, b, re_zakres, im_zakres, tytul);
hl = h * L(:);
r = arrayfun(@(z) max_pierwiastek(a, b, z), hl);
szare = real(L(:)) >= -1e-10; % jak w h_max_teoretyczne
w = ~szare & r < 1;
poza = ~szare & r >= 1;
plot(real(hl(w)), imag(hl(w)), '.', 'Color', [0 0.6 0], 'MarkerSize', 10);
plot(real(hl(poza)), imag(hl(poza)), 'r.', 'MarkerSize', 10);
plot(real(hl(szare)), imag(hl(szare)), '.', 'Color', [0.5 0.5 0.5], 'MarkerSize', 10);
end
