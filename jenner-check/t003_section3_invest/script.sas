/* Question 1 from PSTAT130_HW3.sas */
/* Do-loop compound interest calculation - no external data needed */
/* Tests iterative DO loop, OUTPUT statement, DOLLAR format */

data invest;
	balance = 1000;
	do year = 1 to 5;
		balance = balance * 1.0425;
		output;
	end;
run;
proc print data = invest;
	format balance dollar11.2;
	title 'Question 1';
	footnote 'Balance after 5 years with 4.25% Interest';
run;
