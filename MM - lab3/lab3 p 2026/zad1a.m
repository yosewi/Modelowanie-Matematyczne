function zad1a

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

options = odeset(AbsTol=1e-3, RelTol=1e-3);

[tt, z] = ode45(f, tspan, z0, options);

x1 = z(:,1);  
y1 = z(:,2);
x2 = z(:,3); 
y2 = z(:,4);

figure(1);
clf; 
hold on; 
grid on;

plot(x1, y1, 'b.-', 'DisplayName', 'obiekt 1)');
plot(x2, y2, 'r.-', 'DisplayName', 'obiekt 2');
axis equal;       

hold off;
