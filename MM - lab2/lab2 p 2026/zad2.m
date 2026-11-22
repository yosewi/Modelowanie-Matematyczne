function zad2()
figure; clf
L = 5; Q = 2; rho = 1.06; mu = 0.053; P0 = 1.2e5;
sigma = 0.6;
punkty = linspace(0, L, 500);
e = exp(sym(1));

A0 = 0.15;
syms z A(z) P(z)

dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Asol = dsolve(dAz, A(0) == A0*(1 - sigma/e));
Af = matlabFunction(Asol);
wzor = 4*Q^2/3 * diff(1/Asol, z) + Asol/rho * diff(P, z) + 8*pi*mu*Q/(rho*Asol) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

subplot(2, 1, 1);
hold on;
hAd = plot(punkty, Af(punkty), 'LineWidth', 2);
subplot(2, 1, 2);
hold on;
hPd = plot(punkty, arrayfun(Pf, punkty), 'LineWidth', 2);

AA = A0*(1 - sigma/exp(1));
dA = @(z, a) 4/L * (a - A0) * (1 - 2*z/L);
f = @(z, y) [dA(z, y(1)); -rho/y(1) * ( 4*Q^2/3 * (-1/y(1)^2 * dA(z, y(1))) + 8*pi*mu*Q/(rho*y(1)))];
[zs, Y] = ode45(f, [0 L], [AA; P0]);

subplot(2, 1, 1);
hold on;
hAo = plot(zs, Y(:, 1), 'o');
subplot(2, 1, 2);
hold on;
hPo = plot(zs, Y(:, 2), 'o');

A0 = 0.2;
syms z A(z) P(z)

dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Asol  = dsolve(dAz, A(0) == A0*(1 - sigma/e));
Af = matlabFunction(Asol);
wzor = 4*Q^2/3 * diff(1/Asol, z) + Asol/rho * diff(P, z) + 8*pi*mu*Q/(rho*Asol) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

subplot(2, 1, 1);
hold on;
plot(punkty, Af(punkty), 'LineWidth', 2)
subplot(2, 1, 2);
hold on;
plot(punkty, arrayfun(Pf, punkty), 'LineWidth', 2)

AA = A0*(1 - sigma/exp(1));
dA = @(z, a) 4/L * (a - A0) * (1 - 2*z/L);
f = @(z, y) [dA(z, y(1)); -rho/y(1) * ( 4*Q^2/3 * (-1/y(1)^2 * dA(z, y(1))) + 8*pi*mu*Q/(rho*y(1)))];
[zs, Y] = ode45(f, [0 L], [AA; P0]);

subplot(2, 1, 1);
hold on;
plot(zs, Y(:, 1), 'o')
subplot(2, 1, 2);
hold on;
plot(zs, Y(:, 2), 'o')

A0 = 0.25;
syms z A(z) P(z)

dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Asol = dsolve(dAz, A(0) == A0*(1 - sigma/e));
Af = matlabFunction(Asol);
wzor = 4*Q^2/3 * diff(1/Asol, z) + Asol/rho * diff(P, z) + 8*pi*mu*Q/(rho*Asol) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

subplot(2, 1, 1);
hold on;
plot(punkty, Af(punkty), 'LineWidth', 2)
subplot(2, 1, 2);
hold on;
plot(punkty, arrayfun(Pf, punkty), 'LineWidth', 2)

AA = A0*(1 - sigma/exp(1));
dA = @(z, a) 4/L * (a - A0) * (1 - 2*z/L);
f = @(z, y) [dA(z, y(1)); -rho/y(1) * ( 4*Q^2/3 * (-1/y(1)^2 * dA(z, y(1))) + 8*pi*mu*Q/(rho*y(1)))];
[zs, Y] = ode45(f, [0 L], [AA; P0]);

subplot(2, 1, 1);
hold on;
plot(zs, Y(:, 1), 'o')
subplot(2, 1, 2);
hold on;
plot(zs, Y(:, 2), 'o')


fprintf('A0 = 0.15:  dsolve %.2f   ode45 %.2f\n', dPd1, dPo1);
fprintf('A0 = 0.20:  dsolve %.2f   ode45 %.2f\n', dPd2, dPo2);
fprintf('A0 = 0.25:  dsolve %.2f   ode45 %.2f\n', dPd3, dPo3);