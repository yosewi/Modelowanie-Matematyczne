function rysuj_obszar_stabilnosci(a, b, re_zakres, im_zakres, tytul)
% Obszar stabilności (zamalowany) i jego brzeg (linia)
% a, b - współczynniki metody
% re_zakres, im_zakres - zakresy osi
% tytul - tytuł wykresu

[X, Yi] = meshgrid(linspace(re_zakres(1), re_zakres(2), 301), ...
    linspace(im_zakres(1), im_zakres(2), 301));
R = zeros(size(X));
for k = 1:numel(X)
    R(k) = max_pierwiastek(a, b, X(k) + 1j*Yi(k));
end

hold on
contourf(X, Yi, double(R < 1), [0.5 0.5], 'LineStyle', 'none');
colormap([1 1 1; 0.80 0.88 1.00]);
z = brzeg_obszaru(a, b);
plot(real(z), imag(z), 'b-', 'LineWidth', 1.2);
plot(re_zakres, [0 0], 'k-', [0 0], im_zakres, 'k-');
axis equal
xlim(re_zakres); ylim(im_zakres);
grid on
xlabel('Re(h\lambda)'); ylabel('Im(h\lambda)');
title(tytul);
end
