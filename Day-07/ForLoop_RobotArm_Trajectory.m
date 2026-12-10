%% Day 07 - Robotics Example: 2-Link Robot Arm Trajectory
% Use a FOR loop to calculate the end-effector path of a planar 2-link arm.
% This is a forward-kinematics example (not a hardware controller).

clear; clc; close all;

L1 = 0.35;                 % Link 1 length (m)
L2 = 0.25;                 % Link 2 length (m)

theta1Deg = linspace(10,130,241);
theta2Deg = -45 + 12*sin(deg2rad(2*theta1Deg));

xEE = zeros(size(theta1Deg));
yEE = zeros(size(theta1Deg));

for k = 1:numel(theta1Deg)
    q1 = deg2rad(theta1Deg(k));
    q2 = deg2rad(theta2Deg(k));

    % Planar 2-link forward kinematics
    xEE(k) = L1*cos(q1) + L2*cos(q1 + q2);
    yEE(k) = L1*sin(q1) + L2*sin(q1 + q2);
end

% Choose one pose to draw the two links.
poseIndex = round(numel(theta1Deg)*0.62);
q1 = deg2rad(theta1Deg(poseIndex));
q2 = deg2rad(theta2Deg(poseIndex));

joint1 = [L1*cos(q1), L1*sin(q1)];
endEffector = [joint1(1) + L2*cos(q1+q2), ...
               joint1(2) + L2*sin(q1+q2)];

figure('Name','2-Link Robot Arm Trajectory');
plot(xEE,yEE,'--','LineWidth',1.5);
hold on;
plot([0 joint1(1) endEffector(1)], ...
     [0 joint1(2) endEffector(2)],'o-','LineWidth',3);
plot(0,0,'ks','MarkerFaceColor','k');
plot(xEE(poseIndex),yEE(poseIndex),'ro','MarkerFaceColor','r');
grid on; axis equal;
xlabel('X position (m)');
ylabel('Y position (m)');
title('Robot Arm End-Effector Path and Selected Pose');
legend('End-effector path','Robot arm links','Base','Selected end-effector', ...
       'Location','best');

fprintf('Trajectory points calculated: %d\n',numel(theta1Deg));
fprintf('Selected end-effector position: X = %.3f m, Y = %.3f m\n', ...
        endEffector(1),endEffector(2));
