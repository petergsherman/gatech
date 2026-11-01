r1 = [1; 0; 0];
r2 = [1; 1; 1];
dt = 1.0922;
mu = 1;

[v1, v2] = lambertUniversal(r1, r2, dt, mu);


function [v1, v2] = lambertUniversal(r1, r2, dt, mu)

    k = 0;
    iterate = true;
    
    %compute deltaTheta
    deltaTheta = acos(dot(r1, r2)/(norm(r1) * norm(r2)));
    
    %calculate A
    mag_r1 = norm(r1);
    mag_r2 = norm(r2);
    A = sin(deltaTheta) * sqrt(mag_r1 * mag_r2 / (1 - cos(deltaTheta)));

    %intial guess for z
    z_k = 0;
    
    %initialize iteration table
    iterationData = [];
    
    while iterate
        k = k + 1;
    
        %calculate stumpff functions
        if z_k > 0
            C = (1 - cos(sqrt(z_k))) / z_k;
            S = (sqrt(z_k) - sin(sqrt(z_k))) / sqrt(z_k)^3;
        elseif z_k < 0
            C = (cosh(sqrt(-z_k)) - 1) / (-z_k);
            S = (sinh(sqrt(-z_k)) - sqrt(-z_k)) / sqrt(-z_k)^3;
        else
            C = 1/2;
            S = 1/6;
        end
    
        %calculate y and x
        y = mag_r1 + mag_r2 + A * ((z_k*S - 1) / sqrt(C));
        x = sqrt(y/C);
    
        %calculate time of flight
        deltaT_k = (x^3*S + A*sqrt(y)) / sqrt(mu);
    
        %calculate error
        error = abs(deltaT_k - dt);
    
        %save iteration values
        iterationData(k,:) = [k, z_k, C, S, y, x, deltaT_k, error];
    
        %check convergence
        if error < 1e-6
            iterate = false;
        else
            if deltaT_k < dt
                z_low = z_k;
            else
                z_up = z_k;
            end
    
            z_k = (z_low + z_up)/2;
        end

end

%display iteration table
iterationTable = array2table(iterationData, 'VariableNames', {'Iteration', 'z', 'C', 'S', 'y', 'x', 'deltaT', 'error'});

disp(iterationTable);

%calculate f, g, and gdot
f = 1 - y/mag_r1;
g = A * sqrt(y/mu);
gdot = 1 - y/mag_r2;

%calculate velocity vectors
v1 = (r2 - f*r1)/g;
v2 = (gdot*r2 - r1)/g;

end
