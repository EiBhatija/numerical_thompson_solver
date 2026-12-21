% Initial Parameters
tmax = 100;
level = 12;
gamma = 1;
epsc = 1e-5;

% Saving Results
fid_v = fopen('survey.dat','w');
fid_ec = fopen('ecsurvey.dat','w');

% Looping through charges
for n_c = 2:60;
    
    r0 = 2*rand(n_c,3)-1;
    
    [t,r,v,v_ec] = charges(r0, tmax, level, gamma, epsc);

    % Final Potential energy
    fprintf(fid_v,'%3d %16.10f\n',n_c,v(end));

    % equivalence classes
    fprintf(fid_ec,'%3d ',n_c);
    fprintf(fid_ec,'%d ',v_ec);
    fprintf(fid_ec,'\n');

    
    fprintf('N = %d, V = %.10f\n',n_c,v(end));

end

fclose(fid_v);
fclose(fid_ec);