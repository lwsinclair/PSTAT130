/* Exercise 2 from Section2.sas */
/* Olympics dataset - fully inline, tests PROC PRINT with labels and noobs */

data olympics;
	input hostcity $ year country $;
	cards;
	Rio 2016 Brazil
	London 2012 England
	Beijing 2008 China
	Athens 2004 Greece
	Sydney 2000 Australia
	;
run;
proc print label noobs;
	label hostcity = "Host City"
			year = "Year"
			country = "Country";
	title 'Exercise 2';
run;
