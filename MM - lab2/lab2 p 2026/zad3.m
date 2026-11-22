function zad3()
L = 5; Q = 2; rho = 1.06; mu = 0.053; P0 = 1.2e5;
sigma = 0.6;
e = exp(sym(1));
A0 = 0.15;

syms z A(z) P(z)
dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Az = dsolve(dAz, A(0) == A0*(1 - sigma/e));
wzor = 4*Q^2/3 * diff(1/Az, z) + Az/rho * diff(P, z) + 8*pi*mu*Q/(rho*Az) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

fprintf('P(0) - P(L) = %.2f\n', P0 - Pf(L));

A0 = 0.2;
syms z A(z) P(z)
dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Az = dsolve(dAz, A(0) == A0*(1 - sigma/e));
wzor = 4*Q^2/3 * diff(1/Az, z) + Az/rho * diff(P, z) + 8*pi*mu*Q/(rho*Az) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

fprintf('P(0) - P(L) = %.2f\n', P0 - Pf(L));

A0 = 0.25;
syms z A(z) P(z)
dAz = diff(A, z) == 4/L * (A - A0) * (1 - 2*z/L);
Az = dsolve(dAz, A(0) == A0*(1 - sigma/e));
wzor = 4*Q^2/3 * diff(1/Az, z) + Az/rho * diff(P, z) + 8*pi*mu*Q/(rho*Az) == 0;
Psol = dsolve(wzor, P(0) == P0);
Pf = matlabFunction(Psol);

fprintf('P(0) - P(L) = %.2f\n', P0 - Pf(L));
end