clearvars
clf
t = linspace(0, 2*pi, 200);

a = 1;
b = 2;
xs = sin(t);
xc = cos(2*t);
f1 = @(x) -2*x.*cos(x).^2;
f2 = @(x) -2*x.*sin(x).^2;

subplot(2,1,1)
hold on;
plot(t, f1(a*xs + b*xc));
plot(t, a*f1(xs) + b*f1(xc));
hold off;

subplot(2,1,2)
hold on;
plot(t, f2(a*xs + b*xc));
plot(t, a*f2(xs) + b*f2(xc));
hold off;

c = 0.1;
d = 0.2;


