clear; close all; clc;

% Współczynniki metod: sum a_k y_{n-k} + h sum b_k f_{n-k} = 0
% AB4: y_n = y_{n-1} + h/24*(55f_{n-1} - 59f_{n-2} + 37f_{n-3} - 9f_{n-4})
a_AB4 = [-1 1 0 0 0];
b_AB4 = [0 55 -59 37 -9] / 24;
% E2: y_n = y_{n-2} + 2h*f_n
a_E2 = [-1 0 1];
b_E2 = [2 0 0];

% Obszary stabilności obu metod
figure('Name', 'Obszary stabilnosci');
subplot(1, 2, 1);
rysuj_obszar_stabilnosci(a_AB4, b_AB4, [-1 0.4], [-1 1], 'AB4');
subplot(1, 2, 2);
rysuj_obszar_stabilnosci(a_E2, b_E2, [-1.5 1.5], [-1.5 1.5], 'E2');

% Badania dla obu układów
% T - przedział symulacji, T_dokl - przedział do badania dokładności
uklady = {a(50, 20), b(50, 10)};

for i = 1:numel(uklady)
    u = uklady{i};
    fprintf('\n========== UKŁAD (%s) ==========\n', u.nazwa);

    % metody jako funkcje T i h
    ab4 = @(T, h) adams_bashforth4(u.f, u.y0, T, h);
    e2 = @(T, h) euler_dwukrokowy(u.f, u.y0, T, h);

    % Rozwiązanie wzorcowe
    t_wz = linspace(0, u.T, 2001)';
    Y_wz = rozwiazanie_wzorcowe(u.f, u.y0, t_wz);

    figure('Name', ['Uklad ' u.nazwa ': rozwiazanie wzorcowe']);
    plot(t_wz, Y_wz, 'LineWidth', 1.2);
    grid on; xlabel('t'); ylabel('wartość');
    legend('x(t)', 'y(t)', 'z(t)');
    title(['Układ (' u.nazwa '): rozwiązanie wzorcowe (ode45, tol = 10^{-12})']);

    % Wartości własne jakobianu w każdej chwili trajektorii i h_max w czasie
    [t, hm, L] = h_max_w_czasie(u, a_AB4, b_AB4, 201);
    h_max_AB4 = min(hm); % krok, który jest w obszarze w każdej chwili
    h_max_E2 = h_max_teoretyczne(a_E2, b_E2, L(:), 5);
    fprintf('h_max AB4 = %.4f, h_max E2 = %g (sprawdzane do 5)\n', h_max_AB4, h_max_E2);
    h_mniejszy = 0.9 * h_max_AB4;
    h_wiekszy = 1.25 * h_max_AB4;

    % Stabilność w czasie: h_max(t) i to, czy dla danego h jesteśmy w obszarze
    figure('Name', ['Uklad ' u.nazwa ': stabilnosc w czasie']);
    subplot(2, 1, 1);
    plot(t, hm, 'b-', 'LineWidth', 1.2);
    hold on
    plot([0 u.T], h_mniejszy*[1 1], 'k--', [0 u.T], h_wiekszy*[1 1], 'k:');
    grid on; xlabel('t'); ylabel('h_{max}(t)');
    ylim([0 3*h_max_AB4]);
    legend('h_{max}(t) dla AB4', sprintf('h = %.3f', h_mniejszy), sprintf('h = %.3f', h_wiekszy));
    title(sprintf('Układ (%s): największy stabilny krok w każdej chwili', u.nazwa));
    subplot(2, 1, 2);
    plot(t, modul_w_czasie(a_AB4, b_AB4, L, h_mniejszy), 'b-', ...
        t, modul_w_czasie(a_AB4, b_AB4, L, h_wiekszy), 'r-', ...
        t, modul_w_czasie(a_E2, b_E2, L, 1), 'g-', [0 u.T], [1 1], 'k--', 'LineWidth', 1.2);
    grid on; xlabel('t'); ylabel('max |\zeta|');
    legend(sprintf('AB4, h = %.3f', h_mniejszy), sprintf('AB4, h = %.3f', h_wiekszy), ...
        'E2, h = 1', 'granica 1');
    title('Największy moduł pierwiastka (powyżej 1 = poza obszarem)');

    % h*lambda(t) na obszarach stabilności
    figure('Name', ['Uklad ' u.nazwa ': h*lambda(t)']);
    subplot(1, 2, 1);
    rysuj_hlambda(a_AB4, b_AB4, L, h_wiekszy, [-1 0.4], [-1 1], ...
        sprintf('AB4, h = %.3f', h_wiekszy));
    subplot(1, 2, 2);
    rysuj_hlambda(a_E2, b_E2, L, 1, [-1.5 1.5], [-1.5 1.5], 'E2, h = 1');

    % E2 przy dużych krokach: czy rozwiązanie zostaje ograniczone
    for h = [0.5 1 2 5]
        [~, Y] = e2(u.T, h);
        fprintf('E2, h = %3.1f: największe |x|,|y|,|z| = %.2f (we wzorcu %.2f)\n', ...
            h, max(abs(Y(:))), max(abs(Y_wz(:))));
    end

    % AB4 dla kroku mniejszego i większego od h_max
    figure('Name', ['Uklad ' u.nazwa ': AB4 dla dwoch krokow']);
    kroki = [h_mniejszy, h_wiekszy];
    for k = 1:2
        [t, Y] = ab4(u.T, kroki(k));
        subplot(2, 1, k);
        plot(t_wz, Y_wz(:, 1), 'k-', t, Y(:, 1), 'r.-');
        grid on; xlabel('t'); ylabel('x(t)');
        legend('wzorcowe', 'AB4');
        title(sprintf('Układ (%s), AB4, h = %.3f', u.nazwa, kroki(k)));
    end

    % E2 przy dużym kroku
    figure('Name', ['Uklad ' u.nazwa ': E2 duzy krok']);
    [t, Y] = e2(u.T, 1);
    plot(t_wz, Y_wz(:, 1), 'k-', t, Y(:, 1), 'r.-');
    grid on; xlabel('t'); ylabel('x(t)');
    legend('wzorcowe', 'E2');
    title(sprintf('Układ (%s), E2, h = 1', u.nazwa));

    % Dokładność
    kroki_AB4 = logspace(-2, log10(0.2), 8);
    kroki_E2 = logspace(-3, -1, 8);
    [bl_AB4, p_AB4] = badanie_dokladnosci(ab4, u.f, u.y0, u.T_dokl, kroki_AB4);
    [bl_E2, p_E2] = badanie_dokladnosci(e2, u.f, u.y0, u.T_dokl, kroki_E2);
    fprintf('Doświadczalny rząd (T = %g): AB4 = %.2f, E2 = %.2f\n', u.T_dokl, p_AB4, p_E2);

    figure('Name', ['Uklad ' u.nazwa ': dokladnosc']);
    loglog(kroki_AB4, bl_AB4, 'o-', kroki_E2, bl_E2, 's-', 'LineWidth', 1.2);
    grid on; set(gca, 'XMinorGrid', 'off', 'YMinorGrid', 'off');
    xlabel('h'); ylabel('\delta(h)');
    legend(sprintf('AB4 (rząd %.2f)', p_AB4), sprintf('E2 (rząd %.2f)', p_E2), ...
        'Location', 'southeast');
    title(sprintf('Układ (%s): błąd maksymalny na [0, %g]', u.nazwa, u.T_dokl));
end
