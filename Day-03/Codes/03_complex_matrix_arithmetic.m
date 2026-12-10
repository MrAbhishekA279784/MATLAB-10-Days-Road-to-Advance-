A=[4,1.5i;-3i,2.6];
B=[sqrt(-2i),sqrt(3.1);sqrt(1.8),sqrt(6.2)];
result =(A.'*(1/4))+(inv(B)*sqrt(2.4i));
disp(result) %[output:83dfc61d]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:83dfc61d]
%   data: {"dataType":"text","outputData":{"text":"  -0.0365 + 1.1486i   0.7329 - 1.5622i\n   0.5585 - 0.2439i   0.6950 + 0.8776i\n\n","truncated":false}}
%---
