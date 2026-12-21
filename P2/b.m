function u = b(T, T_dokl)
% Układ (b)
% u.f - prawa strona
% u.J - jakobian
% u.y0 - warunek początkowy
% u.T - przedział symulacji
% u.T_dokl - przedział do badania dokładności
% u.y_rown - punkt równowagi

u.nazwa = 'b';

u.f = @(t, v) [ -1/2*v(1) + 1/8*v(1)*v(3);
    1/2*v(2) - 1/8*v(2)*v(3);
    -1/2*v(3) - 3/20*v(1)*v(3) + 1/20*v(2)*v(3) ];

u.J = @(t, v) [ -1/2 + 1/8*v(3), 0, 1/8*v(1);
    0, 1/2 - 1/8*v(3), -1/8*v(2);
    -3/20*v(3), 1/20*v(3), -1/2 - 3/20*v(1) + 1/20*v(2) ];

u.y0 = [2; 7; 4];
u.T = T;
u.T_dokl = T_dokl;

% Punkt równowagi (f = 0). Tu nie Newtonem, bo rozwiązanie krąży i do
% niczego nie zbiega. Liczymy ręcznie: z = 4, y = 10 + 3x, a do tego
% xy = 14 (stała, bo (xy)' = 0), więc 3x^2 + 10x - 14 = 0.
xr = (-10 + sqrt(10^2 + 4*3*14)) / (2*3);
u.y_rown = [xr; 14/xr; 4];
end
