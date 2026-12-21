function u = a(T, T_dokl)
% Układ (a)
% u.f - prawa strona
% u.J - jakobian
% u.y0 - warunek początkowy
% u.T - przedział symulacji
% u.T_dokl - przedział do badania dokładności
% u.y_rown - punkt równowagi

u.nazwa = 'a';

u.f = @(t, v) [ 1/2 - v(1) - 1/20*v(1)*v(2) + 2/5*v(1)*v(3);
                1 - 1/20*v(2) + 1/10*v(1)*v(2) - 3/10*v(2)*v(3);
                3/4 - 1/20*v(3) - 1/5*v(1)*v(3) + 3/20*v(2)*v(3) ];

u.J = @(t, v) [ -1 - 1/20*v(2) + 2/5*v(3), -1/20*v(1), 2/5*v(1);
                1/10*v(2), -1/20 + 1/10*v(1) - 3/10*v(3), -3/10*v(2);
                -1/5*v(3), 3/20*v(3), -1/20 - 1/5*v(1) + 3/20*v(2) ];

u.y0 = [1; 3; 2];
u.T = T;
u.T_dokl = T_dokl;

% punkt równowagi: fsolve startujący z y(T)
Y = rozwiazanie_wzorcowe(u.f, u.y0, [0 T]);
opcje = optimset('Display', 'off', 'TolFun', 1e-12, 'TolX', 1e-12);
u.y_rown = fsolve(@(v) u.f(0, v), Y(end, :)', opcje);
end
