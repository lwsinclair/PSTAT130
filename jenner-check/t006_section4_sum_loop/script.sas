/* Questions 1 and 2 from Section4.sas */
/* Tests: DO loop with conditional OUTPUT, missing value handling,
   sum statement vs SUM function vs addition with missing */

/* Question 1: Do-End loop with conditional output */
data d000;
N = 20;
do i = 1 to N;
x + 1;
if i > 17 then output;
end;
run;
proc print data = d000;
	title 'Question 1';
	footnote1 'There are three variables in the resulting dataset. Outputs only when i > 17.';
run;

/* Question 2: Missing values - sum statement vs sum() vs addition */
data test;
	x=.;
	y=5;
	a=x+y;
	b=sum(x,y);
	c=5;
	c+x;
	d=5;
	z = d+x+y;
	put a= b= c= d= z=;
run;
proc print data = test;
	title 'Question 2';
	footnote 'SUM function treats missing as 0; addition propagates missing.';
run;
