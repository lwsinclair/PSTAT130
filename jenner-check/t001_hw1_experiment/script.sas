/* Question 3 from HW1_PSTAT130.sas */
/* Experiment dataset - fully inline, tests PROC FORMAT, PROC MEANS, PROC PRINT */
data experiment;
input ID trt $ response;
cards;
001 D1 10
002 D1 14
003 D1 09
004 D2 00
005 D2 05
006 P 20
007 P 22
009 P 11
011 D1 08
013 D2 03
014 D1 02
010 P 00
;
run;
/* part a */
proc print data = experiment;
	title 'Question 3: Part A';
run;
/* part b */
proc means data = experiment mean std;
	var response;
	class trt;
	title 'Question 3: Part B';
run;
/* part c */
proc format;
	value range low-<10 = "Less than 10"
				10-20 = "10 to 20"
				20-high = "Greater than 20";
run;
proc print data = experiment;
	format response range.;
	title 'Question 3: Part C';
run;
/* part d */
proc print data = experiment label;
	label trt = "Treatment"
		response = "Response (time in Months)";
	title 'Question 3: Part D';
run;
/* part e */
proc means data = experiment sum;
	var response;
	class trt;
	title 'Question 3: Part E';
run;
