function zad2()

syms O(t) w t

tspan = [0, 60];
I = 0.6;
L = 0.25;
u = 3;
M0 = 0.1;

A = 1 / sqrt((3 - 0.6*w^2)^2 + (0.25*w)^2);

figure(1);
clf;
fplot(A, [0, 10]);
grid on;

dO = diff(O, t);
d2O = diff(O, t, 2);

w0 = [0.1, 2.2, 4.1];
figure(2);
clf;
for i = 1:3
    m = M0 * cos(w0(i) * t);
    eq = I * d2O + L * dO + u * O == m;
    Oc = dsolve(eq, [O(0) == 0, dO(0) == 0]);

    subplot(3, 1, i);
    fplot(Oc, tspan);
    grid on;
end