function t = siatka(T, h)
% Siatka czasu t_n = n*h, N*h <= T

N = floor(T/h + 1e-9);
t = (0:N)' * h;
end
