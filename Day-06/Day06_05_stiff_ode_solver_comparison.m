%% Day 06 - Stiff ODE Solver Comparison
% Compare ode45 and ode15s on a stiff two-time-scale system:
%   dx/dt = -1000*x + 3000 - 2000*exp(-t)
%   x(0) = 0
%
% ode15s is designed for stiff problems. The comparison is based on
% elapsed time and number of returned time points.

clear; clc; close all;

rhs = @(t,x) -1000*x + 3000 - 2000*exp(-t);
tspan = [0 0.5];
x0 = 0;

opts45 = odeset('RelTol',1e-6,'AbsTol',1e-9);
opts15s = odeset('RelTol',1e-6,'AbsTol',1e-9);

tic;
[t45,x45] = ode45(rhs,tspan,x0,opts45);
time45 = toc;

tic;
[t15s,x15s] = ode15s(rhs,tspan,x0,opts15s);
time15s = toc;

figure('Name','Stiff ODE Solver Comparison');
plot(t45,x45,'o-','MarkerSize',3,'LineWidth',1.1);
hold on;
plot(t15s,x15s,'-','LineWidth',1.6);
grid on;
xlabel('Time (s)'); ylabel('x(t)');
title('ode45 vs ode15s on a Stiff ODE');
legend('ode45','ode15s','Location','best');

fprintf('\nSolver comparison\n');
fprintf('ode45 : %d returned points, %.6f seconds\n',numel(t45),time45);
fprintf('ode15s: %d returned points, %.6f seconds\n',numel(t15s),time15s);
fprintf(['Note: returned points and elapsed time are useful indicators, ' ...
         'but solver performance also depends on tolerances and hardware.\n']);
