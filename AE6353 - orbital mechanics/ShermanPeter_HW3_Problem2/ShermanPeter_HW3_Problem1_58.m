r1 = [1; 0; 0];
r2 = [1; 1; 1];
mu = 1;
dt = 1.0922;

[v1, v2] = lambert(r1, r2, dt, 2, mu);


function [v1, v2] = lambert(r1, r2, dt, P, mu)

i = 0;
iterate = true;

%computing deltaTheta 
deltaTheta = acos(dot(r1, r2)/(vecnorm(r1) * vecnorm(r2)));

%calculate k, l, and m
mag_r1 = vecnorm(r1);
mag_r2 = vecnorm(r2);
k = (mag_r1) * (mag_r2) * (1 - cos(deltaTheta));
l = mag_r1 + mag_r2;
m = (mag_r1) * (mag_r2) * (1 + cos(deltaTheta));

%initialize iteration table
iterationData = [];

while iterate
    i = i + 1;

    %compute a(p)
    a = (m * k * P) / (((2 * m - l^2) * P^2) + (2 * k * l * P - k^2));

    %compute f, fdot, g functions
    f = 1 - (mag_r2/P) * (1 - cos(deltaTheta));
    fdot = sqrt(mu/P) * tan(deltaTheta / 2) * (((1 - cos(deltaTheta)) / P) - (1/mag_r1) - (1/mag_r2));
    g = ((mag_r1 * mag_r2) / sqrt(mu * P)) * sin(deltaTheta);
    gdot = 1 - (mag_r1 / P) * (1 - cos(deltaTheta));

    %compute deltaT based on the sign of a (elliptical or hyperbolic)
    if a > 0
        sindeltaE = - (mag_r1 * mag_r2 * fdot) / sqrt(mu * a);
        cosdeltaE = 1 - (mag_r1 / a) * (1 - f);
        deltaE = mod(atan2(sindeltaE, cosdeltaE),2*pi);
        deltaT = g + sqrt(a^3 / mu) * (deltaE - sin(deltaE));

        %calculate dt/dp for later use
        t = deltaT;
        dtdp = -g / (2 * P) - (3/2) * a * (t-g) * ((k^2 + (2 * m - l^2) * P^2)/(m * k * P^2)) + sqrt(a^3/mu)*(2 * k * sin(deltaE)/(P * (k-l * P)));
    else
        deltaF = acosh(1 - (mag_r1 / a) * (1 - f));
        t = g + sqrt((-a)^3 / mu) * (sinh(deltaF) - deltaF);
        deltaT = t;

        %calculate dt/dp for later use
        dtdp = -g / (2 * P) - (3/2) * a * (t-g) * ((k^2 + (2 * m - l^2) * P^2)/(m * k * P^2)) + sqrt((-a)^3/mu)*(2 * k * sinh(deltaF)/(P * (k-l * P)));
    end

    error = abs(deltaT - dt);

    %save values for current iteration
    iterationData(i,:) = [i, P, a, f, fdot, g, gdot, deltaT, dtdp, error];

    if error < 1e-6
        iterate = false;
    else 
        P = P - (deltaT - dt) / dtdp;
    end

    %prevent infinite iterations
    if i >= 100
        error('Lambert solver did not converge after 100 iterations.');
    end

end %end while

%display iteration table
iterationTable = array2table(iterationData, ...
    'VariableNames', {'Iteration', 'P', 'a', 'f', 'fdot', ...
    'g', 'gdot', 'deltaT', 'dtdp', 'error'});

disp(iterationTable);

%compute velocity vectors
v1 = (1/g) * (r2 - f * r1);
v2 = (1/g) * (gdot * r2 - r1);

end
