%% Day 07 - Mechanical Example: DC Motor Speed Control Using WHILE
% Simulate a DC motor and a PI speed controller using a WHILE loop.
% The loop continues until the target speed remains within tolerance
% for a specified number of consecutive simulation steps, or time expires.

clear; clc; close all;

% DC motor parameters (illustrative SI values)
J  = 0.01;       % Rotor inertia (kg*m^2)
b  = 0.001;      % Viscous friction (N*m*s/rad)
Kt = 0.10;       % Torque constant (N*m/A)
Ke = 0.10;       % Back-emf constant (V*s/rad)
R  = 1.0;        % Armature resistance (ohm)
L  = 0.5;        % Armature inductance (H)

% PI controller and simulation settings
targetSpeed = 80;        % Target angular speed (rad/s)
Kp = 0.015;
Ki = 0.10;
voltageLimit = 12;       % Driver voltage limit (V)
dt = 0.001;              % Time step (s)
maxSteps = 10000;
speedTolerance = 1.5;    % rad/s
requiredStableSteps = 250;

current = 0;             % Armature current (A)
omega = 0;               % Motor speed (rad/s)
integralError = 0;
stableSteps = 0;
step = 0;

timeLog = zeros(maxSteps,1);
speedLog = zeros(maxSteps,1);
currentLog = zeros(maxSteps,1);
voltageLog = zeros(maxSteps,1);

speedError = targetSpeed - omega;

while step < maxSteps && stableSteps < requiredStableSteps
    step = step + 1;
    speedError = targetSpeed - omega;

    % PI controller with voltage saturation
    unsaturatedVoltage = Kp*speedError + Ki*integralError;
    appliedVoltage = min(max(unsaturatedVoltage,-voltageLimit),voltageLimit);

    % Conditional integration to reduce integral windup
    if abs(unsaturatedVoltage-appliedVoltage) < 1e-12 || ...
            sign(speedError) ~= sign(unsaturatedVoltage-appliedVoltage)
        integralError = integralError + speedError*dt;
    end

    % DC motor electrical and mechanical state equations
    di = (appliedVoltage - R*current - Ke*omega)/L;
    domega = (Kt*current - b*omega)/J;

    % Forward Euler integration
    current = current + di*dt;
    omega = omega + domega*dt;

    timeLog(step) = step*dt;
    speedLog(step) = omega;
    currentLog(step) = current;
    voltageLog(step) = appliedVoltage;

    if abs(targetSpeed-omega) <= speedTolerance
        stableSteps = stableSteps + 1;
    else
        stableSteps = 0;
    end
end

% Trim unused preallocated entries
timeLog = timeLog(1:step);
speedLog = speedLog(1:step);
currentLog = currentLog(1:step);
voltageLog = voltageLog(1:step);

figure('Name','DC Motor PI Speed Control');
tiledlayout(3,1);

nexttile;
plot(timeLog,speedLog,'LineWidth',1.5); hold on;
yline(targetSpeed,'--');
grid on; ylabel('Speed (rad/s)');
title('DC Motor Speed Response');
legend('Actual speed','Target speed','Location','best');

nexttile;
plot(timeLog,currentLog,'LineWidth',1.5);
grid on; ylabel('Current (A)');
title('Armature Current');

nexttile;
plot(timeLog,voltageLog,'LineWidth',1.5);
grid on; xlabel('Time (s)'); ylabel('Voltage (V)');
title('Controller Output');

fprintf('Simulation steps: %d\n',step);
fprintf('Final motor speed: %.3f rad/s\n',omega);
fprintf('Target speed: %.3f rad/s\n',targetSpeed);
if stableSteps >= requiredStableSteps
    fprintf('Target speed stayed within tolerance for the required interval.\n');
else
    fprintf('Maximum simulation time reached before stable convergence.\n');
end
