
% Initial Parameters
tmax = 10;
level = 10;
gamma = 1;
epsc = 1e-5;

r0 = [1 0 0; 0 1 0; 0 0 1];

% Running the simulation
[t,r,v,v_ec] = charges(r0,tmax,level,gamma,epsc);

% Displaying results
fprintf('Initial potential: %.8f\n',v(1));
fprintf('Final potential: %.8f\n',v(end));

disp('Equivalence classes:');
disp(v_ec);

% Plotting potential energy
figure;
plot(t,v);
xlabel('Time');
ylabel('Potential Energy');
title('Potential Energy vs Time');
grid on;