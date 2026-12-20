function u = b(T, T_dokl)
% Układ (b), pola jak w a.m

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

% punkt równowagi liczony ręcznie (rozwiązanie krąży, Newton nie zadziała):
% z = 4, y = 10 + 3x, xy = 14, czyli 3x^2 + 10x - 14 = 0
xr = (-10 + sqrt(10^2 + 4*3*14)) / (2*3);
u.y_rown = [xr; 14/xr; 4];
end
