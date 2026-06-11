/* Exercise 2 from Section1.sas */
/* Simple numeric dataset with CARDS/inline data and PROC PRINT */

data test;
input x y z;
cards;
18 2 46
37 46 72
54 80 35
26 20 21
97 30 15
;
run;
proc print data = test;
run;
