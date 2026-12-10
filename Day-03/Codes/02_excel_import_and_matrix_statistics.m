
clc

A = [1 2 3; 4 5 6; 7 8 9];

% Mean of each column -> [4 5 6]
Mean_col = mean(A, 1) %[output:57fd4ea0]

% Mean of each row -> [2; 5; 8]
Mean_rows = mean(A, 2) %[output:5d06cd31]

% Overall mean of all elements -> 5
overall_mean = mean(A, "all") %[output:3187f3c1]

% Define the 4x6 matrix B
B = [5 7 8 9 6 4; 7 8 9 6 4 1; 5 7 8 9 6 3; 1 2 3 6 5 4];


Mean_rows = mean(B, 2) %[output:8edc15bf]

Mean_col = mean(B, 1) %[output:5e870351]


overall_mean = mean(B, "all") %[output:0540c29c]

%%\ excel import
clc
b = table2array(Book1);

maxt = max(max(b)) %[output:178c0f7e]
max_specific = max(max(b(2:5, 2:4))) %[output:3a562d34]
min_specific = min(min(b(2:5, 2:4))) %[output:43bbb528]

[f, I] = max(b) %[output:57e3e541] %[output:700874c1]
[g, i] = max(f) %[output:15a92dd4] %[output:5c25d108]
h=[I(i),i];
B=b(2,3) %[output:85292ab3]
C=b(3,:) %[output:57fe51d8]
D=b(:,2) %[output:94f275f0]
E=b(2:3,1:2) %[output:9ebc3f20]

%extract data form excel
aa=Book1.data2;
bb=Book1(2,:) %[output:5f9ad191]
dd=Book1(6:10,6:8) %[output:182830f5]




%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":44.7}
%---
%[output:57fd4ea0]
%   data: {"dataType":"matrix","outputData":{"columns":3,"name":"Mean_col","rows":1,"type":"double","value":[["4","5","6"]]}}
%---
%[output:5d06cd31]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"Mean_rows","rows":3,"type":"double","value":[["2"],["5"],["8"]]}}
%---
%[output:3187f3c1]
%   data: {"dataType":"textualVariable","outputData":{"name":"overall_mean","value":"5"}}
%---
%[output:8edc15bf]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"Mean_rows","rows":4,"type":"double","value":[["6.5000"],["5.8333"],["6.3333"],["3.5000"]]}}
%---
%[output:5e870351]
%   data: {"dataType":"matrix","outputData":{"columns":6,"name":"Mean_col","rows":1,"type":"double","value":[["4.5000","6.0000","7.0000","7.5000","5.2500","3.0000"]]}}
%---
%[output:0540c29c]
%   data: {"dataType":"textualVariable","outputData":{"name":"overall_mean","value":"5.5417"}}
%---
%[output:178c0f7e]
%   data: {"dataType":"textualVariable","outputData":{"name":"maxt","value":"0.9978"}}
%---
%[output:3a562d34]
%   data: {"dataType":"textualVariable","outputData":{"name":"max_specific","value":"0.9758"}}
%---
%[output:43bbb528]
%   data: {"dataType":"textualVariable","outputData":{"name":"min_specific","value":"0.1239"}}
%---
%[output:57e3e541]
%   data: {"dataType":"matrix","outputData":{"columns":10,"name":"f","rows":1,"type":"double","value":[["0.9906","0.9486","0.8887","0.9758","0.9615","0.7984","0.9978","0.7562","0.9740","0.8747"]]}}
%---
%[output:700874c1]
%   data: {"dataType":"matrix","outputData":{"columns":10,"name":"I","rows":1,"type":"double","value":[["7","8","8","4","3","7","9","6","10","10"]]}}
%---
%[output:15a92dd4]
%   data: {"dataType":"textualVariable","outputData":{"name":"g","value":"0.9978"}}
%---
%[output:5c25d108]
%   data: {"dataType":"textualVariable","outputData":{"name":"i","value":"7"}}
%---
%[output:85292ab3]
%   data: {"dataType":"textualVariable","outputData":{"name":"B","value":"0.1239"}}
%---
%[output:57fe51d8]
%   data: {"dataType":"matrix","outputData":{"columns":10,"name":"C","rows":1,"type":"double","value":[["0.8252","0.7283","0.4062","0.2399","0.9615","0.4029","0.1835","0.1870","0.8627","0.6434"]]}}
%---
%[output:94f275f0]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"D","rows":10,"type":"double","value":[["0.1225"],["0.5548"],["0.7283"],["0.7568"],["0.1412"],["0.2886"],["0.6760"],["0.9486"],["0.3365"],["0.6647"]]}}
%---
%[output:9ebc3f20]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"E","rows":2,"type":"double","value":[["0.2968","0.5548"],["0.8252","0.7283"]]}}
%---
%[output:5f9ad191]
%   data: {"dataType":"tabular","outputData":{"columnNames":["data1","data2","data3","data4","data5","data6","data7","data8","data9","data10"],"columns":10,"dataTypes":["double","double","double","double","double","double","double","double","double","double"],"header":"1×10 table","name":"bb","rows":1,"type":"table","value":[["0.2968","0.5548","0.1239","0.2790","0.6849","0.5904","0.2984","0.6303","0.8285","0.1058"]]}}
%---
%[output:182830f5]
%   data: {"dataType":"tabular","outputData":{"columnNames":["data6","data7","data8"],"columns":3,"dataTypes":["double","double","double"],"header":"5×3 table","name":"dd","rows":5,"type":"table","value":[["0.6482","0.2540","0.7562"],["0.7984","0.3061","0.1289"],["0.4561","0.9231","0.5130"],["0.2974","0.9978","0.5586"],["0.4435","0.9965","0.5762"]]}}
%---
