%%\
% Question 1: Special Matrices & Basic Arithmetic


%%\ Question 1: Special Matrices & Basic Arithmetic


M = magic(4);
I = eye(4);
O = ones(4);

R = M + 5*I - 2*O;

totalSum = sum(R(:));
overallMean = mean(R(:));

% Display results
disp('Magic Matrix M:'); %[output:73ae247f]
disp(M); %[output:62c5651a]

disp('Identity Matrix I:'); %[output:6cc5fb2f]
disp(I); %[output:89380751]

disp('Ones Matrix O:'); %[output:248a2592]
disp(O); %[output:1646845d]

disp('Resultant Matrix R:'); %[output:667b0d05]
disp(R); %[output:2196c63a]

disp('Total Sum:'); %[output:25da5851]
disp(totalSum); %[output:1cbe4df3]

disp('Overall Mean:'); %[output:9afead9f]
disp(overallMean); %[output:1c1bde2f]


%%\
% Question 2: Random Matrices & Sub-matrix Extraction

A = randi([10, 50], 5, 5);

subB = A(2:4, 3:5);

maxSubB = max(subB(:));


disp('Matrix A:'); %[output:32456210]
disp(A); %[output:228682df]

disp('Sub-matrix subB:'); %[output:894ff6ba]
disp(subB); %[output:82fb8507]

disp('Maximum value in subB:'); %[output:2d65be4c]
disp(maxSubB); %[output:14a973d0]

%%\
% Question 3: Diagonal Matrix & Row/Column Statistics

% Task 3a: Create a 4x4 diagonal matrix 'D'
% with [10 20 30 40] on the diagonal.
D = diag([10 20 30 40]);

% Task 3b: Replace the 2nd row of 'D' with [5 15 25 35].
D(2,:) = [5 15 25 35];

% Task 3c: Calculate the sum of each column
% and the mean of each row of 'D'.
colSum = sum(D);
rowMean = mean(D, 2);

% Display results
disp('Matrix D:'); %[output:9cead7f6]
disp(D); %[output:9e2f4b8b]

disp('Sum of each column:'); %[output:5dfb15c7]
disp(colSum); %[output:4177d7c5]

disp('Mean of each row:'); %[output:791239cc]
disp(rowMean); %[output:713c3254]




%%\ QUESTION 4: Finding Maximum Values & Coordinates

P = [12, 45, 23, 10 %[output:group:30e52e6e] %[output:7a5df2cb]
    34, 8, 67, 19 %[output:7a5df2cb]
    51, 29, 14, 88] %[output:group:30e52e6e] %[output:7a5df2cb]

[colMax, rowIdx] = max(P) %[output:87ebf4d8] %[output:471f68f6]

[overallMax, linearIdx] = max(P(:)) %[output:0821223a] %[output:78c5206b]

[rowIdx, colIdx] = ind2sub(size(P), linearIdx) %[output:48b72e05] %[output:1cb8b534]

maxCoord = [rowIdx, colIdx] %[output:9b10b3d4]


%%\ QUESTION 5: Selective Slicing & Aggregations

K = rand(5, 6) %[output:2f44a9ed]

selectedSum = sum(K([1 5], [2 4 6]), 'all') %[output:5018b9a3]

sliceColMean = mean(K(2:4, :), 1) %[output:04d32e9d]


%%\ QUESTION 6: Excel Data Conversion & Sub-matrix Limits

DataArray = table2array(SalesTable) %[output:6e176461]

subData = DataArray(3:8, 2:5) %[output:81d39399]

minOfMax = min(max(subData, [], 1)) %[output:60dfb595]


%%\ QUESTION 7: Table Column Access & Row Slicing

rev = SalesTable.Revenue %[output:42ba6737]

row5 = SalesTable(5, :) %[output:4647cb90]

totalRev = sum(rev) %[output:417947d7]

avgRev = mean(rev) %[output:0f83924f]


%%\ QUESTION 8: Mathematics - Trace of a Magic Square

M5 = magic(5) %[output:43fd0bc4]

diagM = diag(M5) %[output:5e07a769]

traceVal = trace(M5) %[output:953129df]

firstRowSum = sum(M5(1, :)) %[output:5d77060c]


%%\ QUESTION 9: Mathematics - Symmetric Matrix Verification

M = randi([1, 20], 4, 4) %[output:49f4e7d0]

S = 0.5 * (M + M') %[output:95b7bf51]

tempDiff = abs(S - S') %[output:2d8cf4bf]

symCheck = max(tempDiff(:)) %[output:8ec2c386]


%%\ QUESTION 10: Mathematics - Mean Centering Data

X = randi([1, 100], 4, 5) %[output:69bdbed2]

mu = mean(X, 1) %[output:5db73673]

X_centered = X - mu %[output:901af856]

newMean = mean(X_centered, 1) %[output:4fae544c]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:73ae247f]
%   data: {"dataType":"text","outputData":{"text":"Magic Matrix M:\n","truncated":false}}
%---
%[output:62c5651a]
%   data: {"dataType":"text","outputData":{"text":"    16     2     3    13\n     5    11    10     8\n     9     7     6    12\n     4    14    15     1\n\n","truncated":false}}
%---
%[output:6cc5fb2f]
%   data: {"dataType":"text","outputData":{"text":"Identity Matrix I:\n","truncated":false}}
%---
%[output:89380751]
%   data: {"dataType":"text","outputData":{"text":"     1     0     0     0\n     0     1     0     0\n     0     0     1     0\n     0     0     0     1\n\n","truncated":false}}
%---
%[output:248a2592]
%   data: {"dataType":"text","outputData":{"text":"Ones Matrix O:\n","truncated":false}}
%---
%[output:1646845d]
%   data: {"dataType":"text","outputData":{"text":"     1     1     1     1\n     1     1     1     1\n     1     1     1     1\n     1     1     1     1\n\n","truncated":false}}
%---
%[output:667b0d05]
%   data: {"dataType":"text","outputData":{"text":"Resultant Matrix R:\n","truncated":false}}
%---
%[output:2196c63a]
%   data: {"dataType":"text","outputData":{"text":"    19     0     1    11\n     3    14     8     6\n     7     5     9    10\n     2    12    13     4\n\n","truncated":false}}
%---
%[output:25da5851]
%   data: {"dataType":"text","outputData":{"text":"Total Sum:\n","truncated":false}}
%---
%[output:1cbe4df3]
%   data: {"dataType":"text","outputData":{"text":"   124\n\n","truncated":false}}
%---
%[output:9afead9f]
%   data: {"dataType":"text","outputData":{"text":"Overall Mean:\n","truncated":false}}
%---
%[output:1c1bde2f]
%   data: {"dataType":"text","outputData":{"text":"    7.7500\n\n","truncated":false}}
%---
%[output:32456210]
%   data: {"dataType":"text","outputData":{"text":"Matrix A:\n","truncated":false}}
%---
%[output:228682df]
%   data: {"dataType":"text","outputData":{"text":"    27    32    50    37    16\n    50    38    17    17    45\n    22    37    11    25    36\n    38    17    33    28    25\n    37    15    46    50    17\n\n","truncated":false}}
%---
%[output:894ff6ba]
%   data: {"dataType":"text","outputData":{"text":"Sub-matrix subB:\n","truncated":false}}
%---
%[output:82fb8507]
%   data: {"dataType":"text","outputData":{"text":"    17    17    45\n    11    25    36\n    33    28    25\n\n","truncated":false}}
%---
%[output:2d65be4c]
%   data: {"dataType":"text","outputData":{"text":"Maximum value in subB:\n","truncated":false}}
%---
%[output:14a973d0]
%   data: {"dataType":"text","outputData":{"text":"    45\n\n","truncated":false}}
%---
%[output:9cead7f6]
%   data: {"dataType":"text","outputData":{"text":"Matrix D:\n","truncated":false}}
%---
%[output:9e2f4b8b]
%   data: {"dataType":"text","outputData":{"text":"    10     0     0     0\n     5    15    25    35\n     0     0    30     0\n     0     0     0    40\n\n","truncated":false}}
%---
%[output:5dfb15c7]
%   data: {"dataType":"text","outputData":{"text":"Sum of each column:\n","truncated":false}}
%---
%[output:4177d7c5]
%   data: {"dataType":"text","outputData":{"text":"    15    15    55    75\n\n","truncated":false}}
%---
%[output:791239cc]
%   data: {"dataType":"text","outputData":{"text":"Mean of each row:\n","truncated":false}}
%---
%[output:713c3254]
%   data: {"dataType":"text","outputData":{"text":"    2.5000\n   20.0000\n    7.5000\n   10.0000\n\n","truncated":false}}
%---
%[output:7a5df2cb]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"P","rows":3,"type":"double","value":[["12","45","23","10"],["34","8","67","19"],["51","29","14","88"]]}}
%---
%[output:87ebf4d8]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"colMax","rows":1,"type":"double","value":[["51","45","67","88"]]}}
%---
%[output:471f68f6]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"rowIdx","rows":1,"type":"double","value":[["3","1","2","3"]]}}
%---
%[output:0821223a]
%   data: {"dataType":"textualVariable","outputData":{"name":"overallMax","value":"88"}}
%---
%[output:78c5206b]
%   data: {"dataType":"textualVariable","outputData":{"name":"linearIdx","value":"12"}}
%---
%[output:48b72e05]
%   data: {"dataType":"textualVariable","outputData":{"name":"rowIdx","value":"3"}}
%---
%[output:1cb8b534]
%   data: {"dataType":"textualVariable","outputData":{"name":"colIdx","value":"4"}}
%---
%[output:9b10b3d4]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"maxCoord","rows":1,"type":"double","value":[["3","4"]]}}
%---
%[output:2f44a9ed]
%   data: {"dataType":"matrix","outputData":{"columns":6,"name":"K","rows":5,"type":"double","value":[["0.4283","0.3846","0.2653","0.5841","0.2607","0.1615"],["0.4820","0.5830","0.8244","0.1078","0.5944","0.1788"],["0.1206","0.2518","0.9827","0.9063","0.0225","0.4229"],["0.5895","0.2904","0.7302","0.8797","0.4253","0.0942"],["0.2262","0.6171","0.3439","0.8178","0.3127","0.5985"]]}}
%---
%[output:5018b9a3]
%   data: {"dataType":"textualVariable","outputData":{"name":"selectedSum","value":"3.1635"}}
%---
%[output:04d32e9d]
%   data: {"dataType":"matrix","outputData":{"columns":6,"name":"sliceColMean","rows":1,"type":"double","value":[["0.3974","0.3751","0.8458","0.6312","0.3474","0.2320"]]}}
%---
%[output:6e176461]
%   data: {"dataType":"matrix","outputData":{"columns":6,"exponent":"3","name":"DataArray","rows":15,"type":"double","value":[["1.0010","0.0240","0.1200","0.0180","2.8620","0.9158"],["1.0020","0.0450","0.0855","0.0250","3.8225","1.2232"],["1.0030","0.0180","0.2100","0.0150","3.7650","1.2048"],["1.0040","0.0620","0.0650","0.0300","4.0000","1.2800"],["1.0050","0.0350","0.1500","0.0225","5.2275","1.6728"],["1.0060","0.0500","0.0950","0.0400","4.7100","1.5072"],["1.0070","0.0290","0.1750","0.0120","5.0630","1.6202"],["1.0080","0.0740","0.0550","0.0350","4.0350","1.2912"],["1.0090","0.0410","0.1300","0.0200","5.3100","1.6992"],["1.0100","0.0150","0.2400","0.0100","3.5900","1.1488"],["1.0110","0.0580","0.0800","0.0280","4.6120","1.4758"],["1.0120","0.0330","0.1600","0.0195","5.2605","1.6834"],["1.0130","0.0670","0.0700","0.0320","4.6580","1.4906"],["1.0140","0.0220","0.1950","0.0140","4.2760","1.3683"],["1.0150","0.0480","0.1100","0.0260","5.2540","1.6813"]]}}
%---
%[output:81d39399]
%   data: {"dataType":"matrix","outputData":{"columns":4,"exponent":"3","name":"subData","rows":6,"type":"double","value":[["0.0180","0.2100","0.0150","3.7650"],["0.0620","0.0650","0.0300","4.0000"],["0.0350","0.1500","0.0225","5.2275"],["0.0500","0.0950","0.0400","4.7100"],["0.0290","0.1750","0.0120","5.0630"],["0.0740","0.0550","0.0350","4.0350"]]}}
%---
%[output:60dfb595]
%   data: {"dataType":"textualVariable","outputData":{"name":"minOfMax","value":"40"}}
%---
%[output:42ba6737]
%   data: {"dataType":"matrix","outputData":{"columns":1,"exponent":"3","name":"rev","rows":15,"type":"double","value":[["2.8620"],["3.8225"],["3.7650"],["4.0000"],["5.2275"],["4.7100"],["5.0630"],["4.0350"],["5.3100"],["3.5900"],["4.6120"],["5.2605"],["4.6580"],["4.2760"],["5.2540"]]}}
%---
%[output:4647cb90]
%   data: {"dataType":"tabular","outputData":{"columnNames":["OrderID","UnitsSold","UnitPrice","Discount","Revenue","Profit"],"columns":6,"dataTypes":["double","double","double","double","double","double"],"header":"1×6 table","name":"row5","rows":1,"type":"table","value":[["1005","35","150","22.5000","5.2275e+03","1.6728e+03"]]}}
%---
%[output:417947d7]
%   data: {"dataType":"textualVariable","outputData":{"name":"totalRev","value":"6.6446e+04"}}
%---
%[output:0f83924f]
%   data: {"dataType":"textualVariable","outputData":{"name":"avgRev","value":"4.4297e+03"}}
%---
%[output:43fd0bc4]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"M5","rows":5,"type":"double","value":[["17","24","1","8","15"],["23","5","7","14","16"],["4","6","13","20","22"],["10","12","19","21","3"],["11","18","25","2","9"]]}}
%---
%[output:5e07a769]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"diagM","rows":5,"type":"double","value":[["17"],["5"],["13"],["21"],["9"]]}}
%---
%[output:953129df]
%   data: {"dataType":"textualVariable","outputData":{"name":"traceVal","value":"65"}}
%---
%[output:5d77060c]
%   data: {"dataType":"textualVariable","outputData":{"name":"firstRowSum","value":"65"}}
%---
%[output:49f4e7d0]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"M","rows":4,"type":"double","value":[["10","1","14","20"],["14","2","9","11"],["14","7","17","7"],["13","11","15","3"]]}}
%---
%[output:95b7bf51]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"S","rows":4,"type":"double","value":[["10.0000","7.5000","14.0000","16.5000"],["7.5000","2.0000","8.0000","11.0000"],["14.0000","8.0000","17.0000","11.0000"],["16.5000","11.0000","11.0000","3.0000"]]}}
%---
%[output:2d8cf4bf]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"tempDiff","rows":4,"type":"double","value":[["0","0","0","0"],["0","0","0","0"],["0","0","0","0"],["0","0","0","0"]]}}
%---
%[output:8ec2c386]
%   data: {"dataType":"textualVariable","outputData":{"name":"symCheck","value":"0"}}
%---
%[output:69bdbed2]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"X","rows":4,"type":"double","value":[["62","27","53","95","68"],["78","16","46","64","29"],["43","29","88","96","68"],["10","45","52","25","70"]]}}
%---
%[output:5db73673]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"mu","rows":1,"type":"double","value":[["48.2500","29.2500","59.7500","70.0000","58.7500"]]}}
%---
%[output:901af856]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"X_centered","rows":4,"type":"double","value":[["13.7500","-2.2500","-6.7500","25.0000","9.2500"],["29.7500","-13.2500","-13.7500","-6.0000","-29.7500"],["-5.2500","-0.2500","28.2500","26.0000","9.2500"],["-38.2500","15.7500","-7.7500","-45.0000","11.2500"]]}}
%---
%[output:4fae544c]
%   data: {"dataType":"matrix","outputData":{"columns":5,"name":"newMean","rows":1,"type":"double","value":[["0","0","0","0","0"]]}}
%---
