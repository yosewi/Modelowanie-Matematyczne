function u = b(T, T_dokl)
% Układ (b)
% u.f - prawa strona
% u.J - jakobian
% u.y0 - warunek początkowy
% u.T - przedział symulacji
% u.T_dokl - przedział do badania dokładności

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
end
