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
uklady = {a(50, 20), b(100, 10)};

for i = 1:numel(uklady)
    u = uklady{i};
    fprintf('\n========== UKŁAD (%s) ==========\n', u.nazwa);

    % metody jako funkcje T i h
    ab4 = @(T, h) adams_bashforth4(u.f, u.y0, T, h);
    e2 = @(T, h) euler_dwukrokowy(u.f, u.J, u.y0, T, h);

    % Rozwiązanie wzorcowe
    t_wz = linspace(0, u.T, 2001)';
    Y_wz = rozwiazanie_wzorcowe(u.f, u.y0, t_wz);

    figure('Name', ['Uklad ' u.nazwa ': rozwiazanie wzorcowe']);
    plot(t_wz, Y_wz, 'LineWidth', 1.2);
    grid on; xlabel('t'); ylabel('wartość');
    legend('x(t)', 'y(t)', 'z(t)');
    title(['Układ (' u.nazwa '): rozwiązanie wzorcowe (ode45, tol = 10^{-12})']);

    % Wartości własne jakobianu w punkcie równowagi
    lambda_rown = eig(u.J(0, u.y_rown));
    fprintf('Punkt równowagi: [%.4f  %.4f  %.4f]\n', u.y_rown);
    fprintf('Wartości własne jakobianu w punkcie równowagi:\n');
    fprintf('   %8.4f %+8.4fj\n', [real(lambda_rown) imag(lambda_rown)]');

    % Teoretyczny maksymalny krok
    h_teo_AB4 = h_max_teoretyczne(a_AB4, b_AB4, lambda_rown);
    h_teo_E2 = h_max_teoretyczne(a_E2, b_E2, lambda_rown);
    fprintf('h_max teoretyczne (punkt równowagi): AB4 = %.4f, E2 = %g\n', ...
        h_teo_AB4, h_teo_E2);

    % h*lambda na tle obszaru AB4
    figure('Name', ['Uklad ' u.nazwa ': h*lambda']);
    rysuj_obszar_stabilnosci(a_AB4, b_AB4, [-1 0.4], [-1 1], ...
        sprintf('AB4, układ (%s): h\\lambda dla h = %.3f', u.nazwa, h_teo_AB4));
    plot(real(h_teo_AB4*lambda_rown), imag(h_teo_AB4*lambda_rown), 'rx', ...
        'MarkerSize', 10, 'LineWidth', 2);

    % Doświadczalny maksymalny krok
    T_stab = 5 * u.T;
    granica = 10 * max(abs(Y_wz(:)));
    h_eks_AB4 = h_max_eksperymentalne(ab4, T_stab, 0.05, 0.01, granica);
    fprintf('h_max doświadczalne AB4 (T = %g): %.4f\n', T_stab, h_eks_AB4);

    for h = [0.5 1 2 5]
        [~, Y] = e2(T_stab, h);
        fprintf('E2, h = %3.1f: rozwiązanie ograniczone: %d, max|y| = %.3f\n', ...
            h, all(isfinite(Y(:))) && max(abs(Y(:))) < granica, max(abs(Y(:))));
    end

    % AB4 tuż poniżej i tuż powyżej granicy stabilności
    figure('Name', ['Uklad ' u.nazwa ': AB4 przy granicy stabilnosci']);
    kroki = [0.95 1.05] * h_eks_AB4;
    for k = 1:2
        [t, Y] = ab4(u.T, kroki(k));
        subplot(2, 1, k);
        plot(t_wz, Y_wz(:, 1), 'k-', t, Y(:, 1), 'r.-');
        grid on; xlabel('t'); ylabel('x(t)');
        legend('wzorcowe', 'AB4');
        title(sprintf('Układ (%s), AB4, h = %.3f', u.nazwa, kroki(k)));
    end

    % Doświadczalny maksymalny krok na dłuższych przedziałach
    for T_dl = [20 100] * u.T
        h_dl = h_max_eksperymentalne(ab4, T_dl, 0.9*h_teo_AB4, 0.005, granica);
        fprintf('h_max doświadczalne AB4 (T = %g): %.4f\n', T_dl, h_dl);
    end

    % Odległość od punktu równowagi dla h tuż poniżej i tuż powyżej h_max z teorii
    % (tylko (a), bo w (b) rozwiązanie nie zbiega do punktu równowagi)
    if u.nazwa == 'a'
        figure('Name', 'Uklad a: dlugi przedzial');
        for k = [0.99 1.01]
            [t, Y] = ab4(40 * u.T, k * h_teo_AB4);
            semilogy(t, max(abs(Y - u.y_rown'), [], 2));
            hold on
        end
        grid on; xlabel('t'); ylabel('max|y - y_{rown}|');
        legend('h = 0,99 h_{max}', 'h = 1,01 h_{max}');
        title('Układ (a): AB4 na długim przedziale');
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
    grid on; xlabel('h'); ylabel('\delta(h)');
    legend(sprintf('AB4 (rząd %.2f)', p_AB4), sprintf('E2 (rząd %.2f)', p_E2), ...
        'Location', 'southeast');
    title(sprintf('Układ (%s): błąd maksymalny na [0, %g]', u.nazwa, u.T_dokl));
end
