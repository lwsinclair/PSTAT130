/* Question 2 from Section3.sas */
/* Tests SET stacking and MERGE with BY key using inline data */

data one;
	input x y;
	datalines;
	5 11.1
	6 12.2
	7 13.3
	8 14.4
	;
run;
data two;
	input x w $;
	datalines;
	5 a
	6 b
	9 z
	;
run;
data three;
	input z;
	datalines;
	100
	200
	;
run;
/* part A: stack all three datasets */
data one_two;
	set one two;
run;
proc print data = one_two;
	title 'Question 2: part A';
	footnote '7 Rows 3 Columns';
run;
/* part B: stack one, two, three */
data one_two_three;
	set one two three;
run;
proc print data = one_two_three;
	title 'Question 2: part B';
	footnote '9 Rows 4 Columns';
run;
/* part C: merge one and two by x */
proc sort data = one; by x; run;
proc sort data = two; by x; run;
data onetwo;
	merge one two;
	by x;
run;
proc print data = onetwo;
	title 'Question 2: part C';
	footnote '5 Rows 3 Columns';
run;
/* part D: inner join (only matching x values) */
data onetwo_comp;
	merge one(in=inone) two(in=intwo);
	by x;
	if inone and intwo;
run;
proc print data = onetwo_comp;
	title 'Question 2: part D';
	footnote '2 Rows 3 Columns';
run;
