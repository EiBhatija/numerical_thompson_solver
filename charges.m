% Main function (holy smokes it took me so long to figure out)
function[t,r,v,v_ec] = charges(r0,tmax,level,gamma,epsc);
    
    % The number of charges
    n_c = size(r0,1);
    
    % The number of points
    n_t = 2^level + 1;

    % The time step
    dt = tmax/(n_t-1);
    
    % Time Vector
    t = zeros(1,n_t);

    % Updating time Vector
    for n = 1:n_t;
        
        t(n) = (n-1)*dt;
    end
    
    % Position Array
    r = zeros(n_c,3,n_t);
    
    % Normalizing the charges
    for i = 1:n_c;
    
        r(i,:,1) = r0(i,:)/norm(r0(i,:));
    end

    % Second time slice
    r(:,:,2) = r(:,:,1);

    % Time evolution loop
    for n = 2:n_t-1;

        % Force Vector
        f = zeros(n_c,3);

        % The current positions
        p = r(:,:,n);

        % Coordinate difference (Pairwise)
        dx = p(:,1) - p(:,1)';
        dy = p(:,2) - p(:,2)';
        dz = p(:,3) - p(:,3)';
        
        distance = dx.^2 + dy.^2 + dz.^2;

        % Excluding Self Interactions
        distance(1:n_c+1:end) = Inf;

        inv_distance = 1./(distance.*sqrt(distance));

        f(:,1) = sum(dx.*inv_distance,2);
        f(:,2) = sum(dy.*inv_distance,2);
        f(:,3) = sum(dz.*inv_distance,2);
        
        %Updating position
        for i = 1:n_c;
        
            r(i,:,n+1) = (2*r(i,:,n) - (1-gamma*dt/2)*r(i,:,n-1) + dt^2*f(i,:))/(1+gamma*dt/2);
            r(i,:,n+1) = r(i,:,n+1)/norm(r(i,:,n+1));
        end
    end

    % Potential Energy Vector
    v = zeros(1,n_t);

    % Selecting unique charge pairs
    pairs = triu(true(n_c),1);

    % Potential Energy loop
    for n = 1:n_t;
    
        p = r(:,:,n);

        dx = p(:,1) - p(:,1)';
        dy = p(:,2) - p(:,2)';
        dz = p(:,3) - p(:,3)';

        distance = sqrt(dx.^2 + dy.^2 + dz.^2);

        v(n) = sum(1./distance(pairs));
    end

    % Distance matrix for the final time
    d = zeros(n_c,n_c);

    % Loops to calculate distance between charges
    for i = 1:n_c
        for j = i+1:n_c

            distanceVector = r(i,:,end) - r(j,:,end);
            d(i,j) = norm(distanceVector);
            d(j,i) = d(i,j);
        end
    end
    
    % Sorting the distances
    d = sort(d,2);
    
    % Tracking the assigned charges
    assigned = false(n_c,1);
    
    % Equivalence class vector
    v_ec = [];
    
    % Loops for determining equivalence classes
    for i = 1:n_c
    
        if ~assigned(i)
    
            count = 0;
    
            for j = i:n_c
    
                if ~assigned(j)
    
                    difference = abs(d(i,:) - d(j,:));
    
                    if all(difference <= epsc)
    
                        assigned(j) = true;
                        count = count + 1;
                    end
                end
            end
    
            % Storing the number of charges
            v_ec = [v_ec count];
        end
    end
    
    % Sorting in descending order
    v_ec = sort(v_ec,'descend');
end