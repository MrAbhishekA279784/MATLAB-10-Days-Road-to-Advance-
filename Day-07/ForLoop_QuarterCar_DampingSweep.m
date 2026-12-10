%% Day 07 - Mechanical Example: Quarter-Car Suspension Damping Sweep
% Use a FOR loop to compare a quarter-car suspension response for
% several shock-absorber damping coefficients.
%
% State vector:
% z = [body displacement; wheel displacement;
%      body velocity; wheel velocity]
%
% This simplified model uses zero road input after an initial displacement.

clear; clc; close all;

% Quarter-car parameters
ms = 290;             % Sprung mass (kg)
mu = 59;              % Unsprung mass (kg)
ks = 16812;           % Suspension stiffness (N/m)
kt = 190000;          % Tire stiffness (N/m)

dampingValues = [600 1000 1500 2200];  % N*s/m
tspan = [0 5];
initialState = [0.05; 0; 0; 0];       % Initial body displacement (m)

figure('Name','Quarter-Car Damping Comparison');
hold on;
grid on;

rmsBodyAcceleration = zeros(numel(dampingValues),1);

for k = 1:numel(dampingValues)
    cs = dampingValues(k);

    model = @(t,z) quarterCarDynamics(t,z,ms,mu,ks,kt,cs);
    [t,z] = ode45(model,tspan,initialState);

    bodyDisplacement = z(:,1);
    bodyVelocity = z(:,3);
    wheelDisplacement = z(:,2);
    wheelVelocity = z(:,4);

    bodyAcceleration = (-ks*(bodyDisplacement-wheelDisplacement) ...
                        -cs*(bodyVelocity-wheelVelocity))/ms;

    rmsBodyAcceleration(k) = sqrt(mean(bodyAcceleration.^2));

    plot(t,bodyDisplacement,'LineWidth',1.5, ...
        'DisplayName',sprintf('c_s = %g N s/m',cs));
end

xlabel('Time (s)');
ylabel('Sprung-mass displacement (m)');
title('Quarter-Car Body Response for Different Damping Values');
legend('Location','best');

results = table(dampingValues(:),rmsBodyAcceleration, ...
    'VariableNames',{'Damping_Ns_per_m','RMS_BodyAcceleration_m_per_s2'});

fprintf('\nQuarter-car damping comparison:\n');
disp(results);

% Local function: quarter-car two-degree-of-freedom model
function dz = quarterCarDynamics(~,z,ms,mu,ks,kt,cs)
    bodyPosition = z(1);
    wheelPosition = z(2);
    bodyVelocity = z(3);
    wheelVelocity = z(4);

    bodyAcceleration = (-ks*(bodyPosition-wheelPosition) ...
                        -cs*(bodyVelocity-wheelVelocity))/ms;

    wheelAcceleration = (ks*(bodyPosition-wheelPosition) ...
                         +cs*(bodyVelocity-wheelVelocity) ...
                         -kt*wheelPosition)/mu;

    dz = [bodyVelocity; wheelVelocity; ...
          bodyAcceleration; wheelAcceleration];
end
