function zad2()

x0 = 5;
y0 = 120;

t = [0, 3];

f = @(t, z)[1.2 * z(2); -0.01 * z(1) * z(2)];

o = odeset('RelTol', 1e-12, 'AbsTol', 1e-12);

[t, z] = ode45(f, t, [x0; y0], o);

x = z(:, 1);
y = z(:, 2);

figure(1);
clf;
hold on;
plot(t, x, 'r');
hold on;
plot(t, y, 'g');
hold on;

h = 0.2;
t = 0:h:3;
N = length(t);
Z = zeros(N, 2);
Z(1, :) = [x0; y0];

for n = 2:N
    Z(n, :) = Z(n-1, :) + h * f(t(n-1), Z(n-1, :)')';
end

X = Z(:, 1);
Y = Z(:, 2);

plot(t, X, 'r--');
hold on;
plot(t, Y, 'g--');
hold on;