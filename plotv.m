% Initial Parameters
n_c = 12;
tmax = 10;
level = 12;
gamma = 1;
epsc = 1e-5;

% Randomizing the initial position
r0 = 2*rand(n_c,3)-1;

% Simulation
[t, r, v, v_ec] = charges(r0, tmax, level, gamma, epsc);

% Results
fprintf('Initial Potential: %.8f\n', v(1));
fprintf('Final Potential: %.8f\n', v(end));
disp('Equivalence Classes:')
disp(v_ec);

% Plot
figure;
plot(t, v, 'LineWidth', 1.5);
xlabel('Time');
ylabel('Potential Energy V(t)');
title('Potential Energy v Time (12 charges)');
grid on;

% Selecting the 1000th time step so my pc does not die
idx = 1:100:length(t);

% Final time step
idx = unique([idx length(t)]);

% Charge evolution
charges_plot(t(idx),r(:,:,idx),0);

% Final charge configuration
figure(3);
plot3(r(:,1,end),r(:,2,end),r(:,3,end), ...
    '.r','MarkerSize',20);

xlabel('x');
ylabel('y');
zlabel('z');
title('Final Configuration of 12 Charges');

axis([-1 1 -1 1 -1 1]);
axis equal;
grid on;