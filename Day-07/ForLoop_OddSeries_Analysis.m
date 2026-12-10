%% Day 07 - For Loop: Odd-Series Generation and Analysis
% Based on the original Day 07 exercise.
% Generate a sequence with a FOR loop, then calculate its sum and maximum.

clear; clc; close all;

oddSeries = [];

for i = 1:2:15
    oddSeries(end + 1) = 3*i - 1; %#ok<SAGROW>
end

seriesSum = sum(oddSeries);
maxVal = max(oddSeries);

fprintf('Generated series: ');
fprintf('%g ', oddSeries);
fprintf('\nTotal sum = %.2f\n', seriesSum);
fprintf('Maximum value = %.2f\n', maxVal);

figure('Name','For Loop - Odd Series');
stem(oddSeries,'filled','LineWidth',1.4);
grid on;
xlabel('Element index');
ylabel('Value');
title('Series Generated Using a For Loop');
