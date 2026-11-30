revenue = 1500;
expenses = 920;
profit = revenue - expenses %[output:11dbe55c]
totalProfit = profit + 250 %[output:9a81bf21]

A = [10, 15; 20, 25];
B = [5, 10; 8, 2];
totalStock = A + B %[output:6bb02ba5]
sold = [3, 5; 10, 7];
finalStock = totalStock - sold %[output:9f5c248f]

M1 = [2, 4; 1, 3];
M2 = [5, 1; 2, 6];
matProd = M1 * M2 %[output:2d690953]
elemProd = M1 .* M2 %[output:07bbf058]

P = [2, 1, 4; 3, 5, 2];
C = [10; 20; 5];
recipeCost = P * C %[output:7a47cf09]

r = [2, 3, 4];
F = [5, 6, 7];
torque = cross(r, F) %[output:595ab7fc]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:11dbe55c]
%   data: {"dataType":"textualVariable","outputData":{"name":"profit","value":"580"}}
%---
%[output:9a81bf21]
%   data: {"dataType":"textualVariable","outputData":{"name":"totalProfit","value":"830"}}
%---
%[output:6bb02ba5]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"totalStock","rows":2,"type":"double","value":[["15","25"],["28","27"]]}}
%---
%[output:9f5c248f]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"finalStock","rows":2,"type":"double","value":[["12","20"],["18","20"]]}}
%---
%[output:2d690953]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"matProd","rows":2,"type":"double","value":[["18","26"],["11","19"]]}}
%---
%[output:07bbf058]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"elemProd","rows":2,"type":"double","value":[["10","4"],["2","18"]]}}
%---
%[output:7a47cf09]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"recipeCost","rows":2,"type":"double","value":[["60"],["140"]]}}
%---
%[output:595ab7fc]
%   data: {"dataType":"matrix","outputData":{"columns":3,"name":"torque","rows":1,"type":"double","value":[["-3","6","-3"]]}}
%---
