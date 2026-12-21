% Initial Parameters
n_c = 4;
tmax = 10;
gamma = 1;
epsc = 1e-5;

% Initial Positions
r0 = [1 0 0; 0 1 0; 0 0 1; (sqrt(3)/3)*[1 1 1]];

% The Four Discretization levels
level = [10 11 12 13];

% Running the simulations
[t10, r10, ~, ~] = charges(r0, tmax, level(1), gamma, epsc);
[t11, r11, ~, ~] = charges(r0, tmax, level(2), gamma, epsc);
[t12, r12, ~, ~] = charges(r0, tmax, level(3), gamma, epsc);
[t13, r13, ~, ~] = charges(r0, tmax, level(4), gamma, epsc);

% x coordinates
x10 = squeeze(r10(1, 1, :));
x11 = squeeze(r11(1, 1, :));
x12 = squeeze(r12(1, 1, :));
x13 = squeeze(r13(1, 1, :));

% Calculating differences between levels
dx10 = x11(1:2:end) - x10;
dx11 = x12(1:2:end) - x11;
dx12 = x13(1:2:end) - x12;

dx11 = dx11(1:2:end);
dx12 = dx12(1:4:end);

% Convergence plot rho = 2

rho = 2;

figure;

plot(t10, dx10, 'LineWidth', 1.5);
hold on;
plot(t10, rho*dx11, '--', 'LineWidth', 1.5);
plot(t10, rho^2*dx12, ':', 'LineWidth', 1.5);
xlabel('Time');
ylabel('Scaled Differences')
title('Converegence Tests on 4 levels (\rho = 2)')

legend('\delta x_{10}', '2 \delta x_{11}', '4 \delta x_{12}', 'Location', 'best')

grid on;
hold off;

% Convergence plot rho = 4

rho = 4;

figure;

plot(t10, dx10, 'LineWidth', 1.5);
hold on;
plot(t10, rho*dx11, '--', 'LineWidth', 1.5);
plot(t10, rho^2*dx12, ':', 'LineWidth', 1.5);
xlabel('Time');
ylabel('Scaled Differences')
title('Converegence Tests on 4 levels (\rho = 4)')

legend('\delta x_{10}', '4 \delta x_{11}', '16 \delta x_{12}', 'Location', 'best')

grid on;
hold off;