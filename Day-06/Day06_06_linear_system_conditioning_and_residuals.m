%% Day 06 - Linear System, Conditioning and Residual Analysis
% Solve A*x = b, then investigate sensitivity using cond(A).
% This extends symbolic linear-equation solving into numerical analysis.

clear; clc; close all;
format long g;

A = [ 1.00   2.00  -1.00;
      2.00   4.001 -2.00;
      3.00   6.00  -2.99 ];

b = [2.0; 4.001; 6.01];

if rank(A) < size(A,2)
    error('The coefficient matrix is rank deficient; unique solution is not guaranteed.');
end

x = A\b;
residual = A*x - b;
relativeResidual = norm(residual,2)/max(norm(b,2),eps);
conditionNumber = cond(A);

fprintf('Solution vector x:\n');
disp(x);
fprintf('Residual vector A*x-b:\n');
disp(residual);
fprintf('Relative residual: %.6e\n',relativeResidual);
fprintf('Condition number: %.6e\n',conditionNumber);

% Perturb the right-hand side slightly and observe the solution change.
deltaB = [1e-5; -1e-5; 1e-5];
xPerturbed = A\(b + deltaB);

fprintf('\nPerturbed solution:\n');
disp(xPerturbed);
fprintf('Change in solution norm: %.6e\n',norm(xPerturbed-x,2));

figure('Name','Linear System Diagnostics');
tiledlayout(1,2);

nexttile;
bar(residual);
grid on; xlabel('Equation'); ylabel('Residual');
title('Residual per Equation');

nexttile;
bar([x xPerturbed]);
grid on; xlabel('Unknown'); ylabel('Value');
title('Original vs Perturbed Solution');
legend('Original','Perturbed','Location','best');
