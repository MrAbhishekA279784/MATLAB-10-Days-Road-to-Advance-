%% Day 06 - Polynomial Root Analysis
% Analyze a polynomial using roots() and polyval().
% Polynomial:
%   p(s) = s^4 + 2*s^3 + 5*s^2 + 4*s + 8

clear; clc; close all;

coefficients = [1 2 5 4 8];
rootValues = roots(coefficients);

fprintf('Polynomial coefficients:\n');
disp(coefficients);
fprintf('Computed roots:\n');
disp(rootValues);

% Verify each computed root by evaluating the polynomial at that root.
rootResiduals = polyval(coefficients,rootValues);
fprintf('Polynomial values at computed roots (should be near zero):\n');
disp(rootResiduals);

% Plot the polynomial for real input values.
s = linspace(-4,2,1000);
p = polyval(coefficients,s);

figure('Name','Polynomial Root Analysis');
plot(s,p,'LineWidth',1.6);
hold on;
yline(0,'k--');
grid on;
xlabel('s'); ylabel('p(s)');
title('Polynomial Function on the Real Axis');

% Display root locations in the complex plane.
figure('Name','Roots in Complex Plane');
plot(real(rootValues),imag(rootValues),'x','MarkerSize',10,'LineWidth',2);
xline(0,'k:'); yline(0,'k:');
grid on; axis equal;
xlabel('Real Part'); ylabel('Imaginary Part');
title('Polynomial Roots');

fprintf('Maximum root verification error: %.6e\n',max(abs(rootResiduals)));
