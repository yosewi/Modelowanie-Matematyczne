function zad3

clear; clc;

G  = 1;
m1 = 1.4;
m2 = 2.3;
tspan = [0 2];

x1_0  =  5/(34*G*m1^2*m2);
y1_0  = 0;
x2_0  = -5/(34*G*m1*m2^2);
y2_0  = 0;

vx1_0 = 0;
vy1_0 =  (17*G*m1*m2^2)/(5*(m1 + m2));
vx2_0 = 0;
vy2_0 = -(17*G*m1^2*m2)/(5*(m1 + m2));

z0 = [x1_0; y1_0; x2_0; y2_0; vx1_0; vy1_0; vx2_0; vy2_0];

r3 = @(z) ((z(3) - z(1))^2 + (z(4) - z(2))^2)^(3/2);

f = @(t, z) [ z(5);
    z(6);
    z(7);
    z(8);
    G*m2*(z(3) - z(1)) / r3(z);
    G*m2*(z(4) - z(2)) / r3(z);
    G*m1*(z(1) - z(3)) / r3(z);
    G*m1*(z(2) - z(4)) / r3(z) ];

v = linspace(0, 2*pi, 1000);
rv = (m1 + m2) ./ (4*G*m1^2*m2^2 * (1 + 7/10*cos(v)));

x1_t =  m2/(m1 + m2) * rv .* cos(v);
y1_t =  m2/(m1 + m2) * rv .* sin(v);
x2_t = -m1/(m1 + m2) * rv .* cos(v);
y2_t = -m1/(m1 + m2) * rv .* sin(v);

tol = [1e-3, 1e-4, 1e-5];
for k = 1:3

t = tol(k);
options = odeset(AbsTol=t, RelTol=t);

[tt, z] = ode45(f, tspan, z0, options);

x1 = z(:,1);
y1 = z(:,2);
x2 = z(:,3); 
y2 = z(:,4);

v_t = atan2(y1 - y2, x1 - x2);

for o = 2:length(tt)
        if v_t(o-1) < 0 && v_t(o) >= 0
            T = tt(o);
                break;
        end
    end
    T
end

