%%\ Example 1 Modulus of positive number 
a=25 %[output:5aaf0665]
diviser1=4 %[output:1453ba6d]
result1= mod(a,diviser1) %[output:56072ec8]
display(['(mod25,4)=',num2str(result1)]) %[output:40c684b3]

%%\ Example 2 modulus with a negative number
b=-25;
div2=4;
res2= mod(b,div2) %[output:10eed320]
disp(['mod (-25,4)=',num2str(res2)]) %[output:5b307307]

%%\ Example 3 modulus operation on an array

array=[5,10,15,20,25] %[output:9ceaf365]
div3=3 %[output:08599cd5]
res3= mod(array,div3) %[output:5b6e491a]
disp('mod([5,10,15,20,25],3=') %[output:8e8477ce]
disp(res3) %[output:9c4a7bb2]

%%\ Example 4 practical use of mod Determining odd or even
clear all
clc

numbers = 0:20; %array of numbers from 0 to 20
isodd = mod(numbers, 2) ==1; %logical array, true if number is odd
disp('numbers: '); %[output:07eedf11]
disp(numbers); %[output:7994d8d1]
disp('odd numbers: '); %[output:6a47c332]
disp(numbers(isodd)); %[output:28293ba5]

%%\ use mod to find the array for divisibilty test of 3 for numbers ranging from 0 to 30
nums = 0:30;
rem_array = mod(nums, 3) %[output:9c5007c3]
div_test = (mod(nums, 3) == 0) %[output:79a6e0c9]
divisible_by_3 = nums(div_test) %[output:9c7366df]

%%\ how to solve linear equations
clc 
clear all
syms x y z
eq1  = 2*x+8*y-9*z==15;
eq2  = 9*x-6*y+12*z==21;
eq3  = 10*x+14*y+2*z==40;
sol1 = solve([eq1,eq2,eq3],[x,y,z]) %[output:600c2056]

%%\ system of 3 linear equations
clc 
clear all
syms x y z 
eq1  = sqrt(2)*x+sqrt(3)*y+sqrt(5)*z==10;
eq2  = 2*sqrt(2)*x-sqrt(3)*y+sqrt(5)*z==6;
eq3  = sqrt(2)*x+2*sqrt(3)*y-sqrt(5)*z==3;
sol1 = solve([eq1,eq2,eq3],[x,y,z]) %[output:1fad3348]

%%\ solving algebraic equations 
clc
clear all
% 5x+ 3=0
f[5 3]; %[output:948a9c6b]
roots(f);

% 3x^2-4x+7+0
f1=[3 -4 7]
roots(f1)

%2x^2-5x^3-4x+7=0

f2=[2 -5 0 -4 7]
roots=(f2)


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:5aaf0665]
%   data: {"dataType":"textualVariable","outputData":{"name":"a","value":"25"}}
%---
%[output:1453ba6d]
%   data: {"dataType":"textualVariable","outputData":{"name":"diviser1","value":"4"}}
%---
%[output:56072ec8]
%   data: {"dataType":"textualVariable","outputData":{"name":"result1","value":"1"}}
%---
%[output:40c684b3]
%   data: {"dataType":"text","outputData":{"text":"(mod25,4)=1\n","truncated":false}}
%---
%[output:10eed320]
%   data: {"dataType":"textualVariable","outputData":{"name":"res2","value":"3"}}
%---
%[output:5b307307]
%   data: {"dataType":"text","outputData":{"text":"mod (-25,4)=3\n","truncated":false}}
%---
%[output:9ceaf365]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"array","rows":1,"type":"double","value":[["5","10","15","20","25"]]}}
%---
%[output:08599cd5]
%   data: {"dataType":"textualVariable","outputData":{"name":"div3","value":"3"}}
%---
%[output:5b6e491a]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"res3","rows":1,"type":"double","value":[["2","1","0","2","1"]]}}
%---
%[output:8e8477ce]
%   data: {"dataType":"text","outputData":{"text":"mod([5,10,15,20,25],3=\n","truncated":false}}
%---
%[output:9c4a7bb2]
%   data: {"dataType":"text","outputData":{"text":"     2     1     0     2     1\n\n","truncated":false}}
%---
%[output:07eedf11]
%   data: {"dataType":"text","outputData":{"text":"numbers: \n","truncated":false}}
%---
%[output:7994d8d1]
%   data: {"dataType":"text","outputData":{"text":"     0     1     2     3     4     5     6     7     8     9    10    11    12    13    14    15    16    17    18    19    20\n\n","truncated":false}}
%---
%[output:6a47c332]
%   data: {"dataType":"text","outputData":{"text":"odd numbers: \n","truncated":false}}
%---
%[output:28293ba5]
%   data: {"dataType":"text","outputData":{"text":"     1     3     5     7     9    11    13    15    17    19\n\n","truncated":false}}
%---
%[output:9c5007c3]
%   data: {"dataType":"matrix","outputData":{"columns":31,"name":"rem_array","rows":1,"type":"double","value":[["0","1","2","0","1","2","0","1","2","0","1","2","0","1","2","0","1","2","0","1","2","0","1","2","0","1","2","0","1","2"]]}}
%---
%[output:79a6e0c9]
%   data: {"dataType":"matrix","outputData":{"columns":31,"header":"1×31 logical array","name":"div_test","rows":1,"type":"logical","value":[["1","0","0","1","0","0","1","0","0","1","0","0","1","0","0","1","0","0","1","0","0","1","0","0","1","0","0","1","0","0"]]}}
%---
%[output:9c7366df]
%   data: {"dataType":"matrix","outputData":{"columns":11,"name":"divisible_by_3","rows":1,"type":"double","value":[["0","3","6","9","12","15","18","21","24","27","30"]]}}
%---
%[output:600c2056]
%   data: {"dataType":"textualVariable","outputData":{"header":"struct with fields:","name":"sol1","value":"    x: 23\/7\n    y: 4\/7\n    z: -3\/7\n"}}
%---
%[output:1fad3348]
%   data: {"dataType":"textualVariable","outputData":{"header":"struct with fields:","name":"sol1","value":"    x: 2^(1\/2)\n    y: 3^(1\/2)\n    z: 5^(1\/2)\n"}}
%---
%[output:948a9c6b]
%   data: {"dataType":"error","outputData":{"errorType":"syntax","isTransient":false,"text":"Unexpected '['. When calling a function or indexing a variable, use parentheses."}}
%---
