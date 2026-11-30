clear all
clc

a = [2 8 9];
b = [3 4 6];

t_dot = dot(a,b);
t_cross = cross(a,b);


c = [1 2 3];
d = [3; 4; 6];

t2dot = dot(c, d) %[output:284d37fb]
t2cross = cross(c, d) %[output:33ecf7ed]
c=transpose (t2cross) %[output:6d257a10]
d=t2cross' %[output:1707e1c0]



%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:284d37fb]
%   data: {"dataType":"textualVariable","outputData":{"name":"t2dot","value":"29"}}
%---
%[output:33ecf7ed]
%   data: {"dataType":"matrix","outputData":{"columns":3,"name":"t2cross","rows":1,"type":"double","value":[["0","3","-2"]]}}
%---
%[output:6d257a10]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"c","rows":3,"type":"double","value":[["0"],["3"],["-2"]]}}
%---
%[output:1707e1c0]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"d","rows":3,"type":"double","value":[["0"],["3"],["-2"]]}}
%---
