function zad1()

syms O(t) m(t) w t
tspan = [0, 60];

I = 0.6;
L = 0.25;
u = 3;
M0 = 0.1;
t0 = 0;

dO = diff(O, t);
d2O = diff(diff(O, t), t);

m(t) = M0 * dirac(t - t0);

eqn = I * d2O + L * dO + u * O == m(t);

eqnF = fourier(lhs(eqn)) == fourier(rhs(eqn));
eqnF = isolate(eqnF, fourier(O(t), t, w));

yF = ifourier(rhs(eqnF));
yF = simplify(yF);

syms x
tt = linspace(0, 60, 3000);
yy = double(subs(yF, x, tt));

figure(1);
clf;
plot(tt, real(yy));
grid on;