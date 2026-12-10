a= zeros(5,5);
b= ones(4,4);
c = eye(3);
d =diag([1 2 3 4]);
e = rand(5,5);
f =randi([5,20],5,5) %[output:3aaec71c]
g =magic(4) %[output:2669b08f]
%%\ sum function
clc
clear all
A= [1 2 3 4; 4 5 6 7; 7 8 9 10; 11 12 13 14 ] %[output:377ee31a]
%SUM OF ALL
total_sum= sum(A,"all") %[output:911ce241]
%sum along different dimensions
coloum_sum= sum(A,2) %[output:9c28aaed]
cloum_sum1= sum(A(:,3)) %[output:34c610f7]
%sum of row
Row_sum =sum(A,2) %[output:546af5c7]
row_sum1= sum(A(2,:)) %[output:798e42bd]
%sum of element in specific row
row_SUM = sum(A(2,:)) %[output:5b06c295]
%sum of specific two coloums
slected_rows_sum = sum(A([1,3]));
% sum of sub martix
submatrix_sum = sum(sum(A([1,3], [2,4]))) %[output:797c5f3b]
%consider a matrix
B =[4 5 7 8 5; 8 9 6 1 4; 7 2 5 6 3; 4 8 9 6 5] %[output:8dd8eb45]
%performs sum of emements of 3&4 row and 1&4 col
sub_sum = sum(sum(B([3, 4], [1, 4])));
% Consider a matrix B = [4 5 7 8 5; 8 9 6 1 4; 7 2 5 6 3; 4 8 9 6 5]
% Perform sum of elements in 3&4 row and 1&4 col, sum of 2&3 col, sum of 1&4 row.

B = [4 5 7 8 5; 8 9 6 1 4; 7 2 5 6 3; 4 8 9 6 5] %[output:31f1c20c]

% Submatrix (rows 3 & 4, cols 1 & 4) -> 23
Submatrix_sum = sum(sum(B([3, 4], [1, 4]))) %[output:4831bd89]

% Individual sums of cols 2 & 3 -> [24 27] (use sum(B(:,[2,3]), "all") for 51)
Selected_col_sum = sum(B(:, [2, 3])) %[output:999dba8b]

% Individual sums of rows 1 & 4 -> [29; 32] (use sum(B([1,4],:), "all") for 61)
Selected_rows_sum = sum(B([1, 4], :), 2) %[output:7f8ca355]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:3aaec71c]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"f","rows":5,"type":"double","value":[["18","11","7","18","6"],["6","19","18","14","8"],["11","7","14","10","6"],["9","9","13","13","7"],["17","7","7","11","8"]]}}
%---
%[output:2669b08f]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"g","rows":4,"type":"double","value":[["16","2","3","13"],["5","11","10","8"],["9","7","6","12"],["4","14","15","1"]]}}
%---
%[output:377ee31a]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"A","rows":4,"type":"double","value":[["1","2","3","4"],["4","5","6","7"],["7","8","9","10"],["11","12","13","14"]]}}
%---
%[output:911ce241]
%   data: {"dataType":"textualVariable","outputData":{"name":"total_sum","value":"116"}}
%---
%[output:9c28aaed]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"coloum_sum","rows":4,"type":"double","value":[["10"],["22"],["34"],["50"]]}}
%---
%[output:34c610f7]
%   data: {"dataType":"textualVariable","outputData":{"name":"cloum_sum1","value":"31"}}
%---
%[output:546af5c7]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"Row_sum","rows":4,"type":"double","value":[["10"],["22"],["34"],["50"]]}}
%---
%[output:798e42bd]
%   data: {"dataType":"textualVariable","outputData":{"name":"row_sum1","value":"22"}}
%---
%[output:5b06c295]
%   data: {"dataType":"textualVariable","outputData":{"name":"row_SUM","value":"22"}}
%---
%[output:797c5f3b]
%   data: {"dataType":"textualVariable","outputData":{"name":"submatrix_sum","value":"24"}}
%---
%[output:8dd8eb45]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"B","rows":4,"type":"double","value":[["4","5","7","8","5"],["8","9","6","1","4"],["7","2","5","6","3"],["4","8","9","6","5"]]}}
%---
%[output:31f1c20c]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"B","rows":4,"type":"double","value":[["4","5","7","8","5"],["8","9","6","1","4"],["7","2","5","6","3"],["4","8","9","6","5"]]}}
%---
%[output:4831bd89]
%   data: {"dataType":"textualVariable","outputData":{"name":"Submatrix_sum","value":"23"}}
%---
%[output:999dba8b]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"Selected_col_sum","rows":1,"type":"double","value":[["24","27"]]}}
%---
%[output:7f8ca355]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"Selected_rows_sum","rows":2,"type":"double","value":[["29"],["32"]]}}
%---
