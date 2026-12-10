%% Day 07 - Robotics Example: Do-While Equivalent for Robot Homing
% MATLAB does not provide a native DO-WHILE statement.
% A WHILE TRUE loop with BREAK reproduces its behavior:
% the homing action runs at least once, then the home sensor is checked.

clear;
clc; 
close all;

axisPosition = 120;      % Initial linear-axis position (mm)
stepPerCycle = 7.5;      % Homing movement per cycle (mm)
homeThreshold = 0.5;     % Home switch activation threshold (mm)
maxCycles = 30;          % Safety limit

positionLog = zeros(maxCycles,1);
cycle = 0;
homeSwitchActive = false;

while true
    cycle = cycle + 1;

    % Move the axis toward its mechanical home position.
    axisPosition = max(axisPosition-stepPerCycle,0);
    positionLog(cycle) = axisPosition;

    % Read/simulate the home limit switch after movement.
    homeSwitchActive = axisPosition <= homeThreshold;

    fprintf('Homing cycle %02d: axis position = %.2f mm\n', ...
            cycle,axisPosition);

    % Exit when the home switch is detected.
    if homeSwitchActive
        break;
    end

    % Safety timeout prevents an endless homing loop.
    if cycle >= maxCycles
        warning('Homing stopped: maximum cycle count reached.');
        break;
    end
end

positionLog = positionLog(1:cycle);

figure('Name','Robot Linear Axis Homing');
stairs(1:cycle,positionLog,'LineWidth',1.6);
hold on;
yline(homeThreshold,'r--','Home switch threshold');
grid on;
xlabel('Homing cycle');
ylabel('Axis position (mm)');
title('Robot Axis Homing Using a Do-While Equivalent');

if homeSwitchActive
    fprintf('Homing successful. Home position detected after %d cycles.\n',cycle);
else
    fprintf('Homing did not reach the home switch.\n');
end
