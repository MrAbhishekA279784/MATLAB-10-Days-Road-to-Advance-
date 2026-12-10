%% Day 06 - Second-Order Damped Oscillator
% Numerically solve:
%   m*x'' + c*x' + k*x = F0*cos(w*t)
% Convert the second-order equation into two first-order equations.

clear; clc; close all;

m = 1.5;          % mass (kg)
c = 1.2;          % damping coefficient (N*s/m)
k = 18;           % spring stiffness (N/m)
F0 = 3.0;         % forcing amplitude (N)
w = 2.0;          % forcing frequency (rad/s)

x0 = 0.15;        % initial displacement (m)
v0 = 0.0;         % initial velocity (m/s)
tspan = [0 25];

% State vector z = [x; v]
odeFunction = @(t,z) [ ...
    z(2); ...
    (F0*cos(w*t) - c*z(2) - k*z(1))/m ...
];

opts = odeset('RelTol',1e-8,'AbsTol',1e-10);
[t,z] = ode45(odeFunction,tspan,[x0;v0],opts);

x = z(:,1);
v = z(:,2);
acceleration = (F0*cos(w*t) - c*v - k*x)/m;

figure('Name','Second-Order Damped Oscillator');
tiledlayout(2,2);

nexttile;
plot(t,x,'LineWidth',1.6); grid on;
xlabel('Time (s)'); ylabel('Displacement (m)');
title('Displacement Response');

nexttile;
plot(t,v,'LineWidth',1.6); grid on;
xlabel('Time (s)'); ylabel('Velocity (m/s)');
title('Velocity Response');

nexttile;
plot(t,acceleration,'LineWidth',1.6); grid on;
xlabel('Time (s)'); ylabel('Acceleration (m/s^2)');
title('Acceleration Response');

nexttile;
plot(x,v,'LineWidth',1.6); grid on;
xlabel('Displacement (m)'); ylabel('Velocity (m/s)');
title('Phase Plane');

wn = sqrt(k/m);
zeta = c/(2*sqrt(m*k));
fprintf('Natural frequency: %.4f rad/s\n',wn);
fprintf('Damping ratio: %.4f\n',zeta);
fprintf('Maximum absolute displacement: %.4f m\n',max(abs(x)));
