%% Day 06 - Coupled Nonlinear Differential Equations
% Solve and visualize a coupled nonlinear ODE system using ode45.
% Model:
%   dx/dt = y
%   dy/dt = -0.4*y - 4*sin(x)
%
% Initial conditions and parameters can be modified below.

clear; clc; close all;

tspan = [0 20];
initialState = [1.0; 0.0];  % [position; velocity]

odeFunction = @(t, state) [ ...
    state(2); ...
    -0.4*state(2) - 4*sin(state(1)) ...
];

options = odeset('RelTol',1e-8,'AbsTol',1e-10);
[t, state] = ode45(odeFunction, tspan, initialState, options);

position = state(:,1);
velocity = state(:,2);

figure('Name','Coupled Nonlinear ODE');
tiledlayout(2,2);

nexttile;
plot(t, position, 'LineWidth', 1.6);
grid on; xlabel('Time (s)'); ylabel('Position (rad)');
title('Angular Position');

nexttile;
plot(t, velocity, 'LineWidth', 1.6);
grid on; xlabel('Time (s)'); ylabel('Velocity (rad/s)');
title('Angular Velocity');

nexttile;
plot(position, velocity, 'LineWidth', 1.6);
grid on; xlabel('Position (rad)'); ylabel('Velocity (rad/s)');
title('Phase Portrait');

nexttile;
plot(t, 0.5*velocity.^2 + 4*(1-cos(position)), 'LineWidth', 1.6);
grid on; xlabel('Time (s)'); ylabel('Energy (approx.)');
title('Energy Trend');

fprintf('ODE45 completed with %d time steps.\n', numel(t));
fprintf('Final position: %.6f rad\n', position(end));
fprintf('Final velocity: %.6f rad/s\n', velocity(end));
