clc; 
clear;

%  (a) 
revenue = 1500;
expenses = 920;
profit = revenue - expenses %[output:52bc21e3]
totalProfit = profit + 250 %[output:78b77be1]

% (b) 
A = [10 15; 20 25];
B = [5 10; 8 2];
totalStock = A + B %[output:69a48db5]

sold = [3 5; 10 7];
finalStock = totalStock - sold %[output:13ed9e7c]


M1 = [2 4; 1 3];
M2 = [5 1; 2 6];

matProd  = M1 * M2 %[output:6f5b6673]
elemProd = M1 .* M2 %[output:321ef76d]



%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:52bc21e3]
%   data: {"dataType":"textualVariable","outputData":{"name":"profit","value":"580"}}
%---
%[output:78b77be1]
%   data: {"dataType":"textualVariable","outputData":{"name":"totalProfit","value":"830"}}
%---
%[output:69a48db5]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"totalStock","rows":2,"type":"double","value":[["15","25"],["28","27"]]}}
%---
%[output:13ed9e7c]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"finalStock","rows":2,"type":"double","value":[["12","20"],["18","20"]]}}
%---
%[output:6f5b6673]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"matProd","rows":2,"type":"double","value":[["18","26"],["11","19"]]}}
%---
%[output:321ef76d]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"elemProd","rows":2,"type":"double","value":[["10","4"],["2","18"]]}}
%---
