clearvars
clf
t = linspace(0, 2*pi, 200);

a = 1;
b = 2;
c = 0.1;
d = 0.2;
xs = sin(t);
xc = cos(2*t);
f1 = @(x) -2*x.*cos(x).^2;
f2 = @(x) -2*x.*sin(x).^2;

clf;
subplot(2,1,1)
hold on;
plot(t, f1(a*xs + b*xc) + f2(a*xs + b*xc));
plot(t, a*f1(xs) + b*f1(xc) + a*f2(xs) + b*f2(xc));
hold off;

subplot(2,1,2)
hold on;
plot(t, f1(c*xs + d*xc) + f2(c*xs + d*xc));
plot(t, c*f1(xs) + d*f1(xc) + c*f2(xs) + d*f2(xc));
hold off;

