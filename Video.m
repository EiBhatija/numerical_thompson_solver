n_c = 12;
tmax = 10;
level = 12;
gamma = 1;
epsc = 1e-5;

r0 = 2*rand(n_c,3)-1;

[t,r,v,v_ec] = charges(r0, tmax, level, gamma, epsc);

fprintf('Final Potential: %.10f\n', v(end));

n_frames = 600;

% Making sure time steps are evenly spaced
idx = round(linspace(1, length(t), n_frames));

% Video whoopee
charges_video(t(idx),r(:,:,idx));