/* Questions 1-2 from Section4.sas */
/* Tests: unit conversion logic (CM to IN), PROC SORT, MERGE by ID,
   PROC MEANS with CLASS - height/group data substituted inline */

/* Height data with mixed units (substituted from Section4.sas external file) */
data height;
	input ID $ height units $;
	datalines;
ID1 68 IN
ID2 172 CM
ID3 71 IN
ID4 155 CM
ID5 65 IN
ID6 180 CM
ID7 70 IN
ID8 162 CM
ID9 67 IN
ID10 175 CM
;
run;
proc print data = height;
	title 'Question 1: Height Data';
	footnote 'Descriptor Portion of Height Data';
run;

/* Convert CM to inches */
data height_in(drop = units);
	set height;
	if UPCASE(units) = 'CM' then do;
		height = height/2.54;
	end;
run;
proc print data = height_in;
	footnote 'All heights in Inches and Units Column Dropped';
run;

/* Question 2: Group assignments */
data group;
	input ID $ group $;
	datalines;
ID1 A
ID2 B
ID3 A
ID4 B
ID5 A
ID6 B
ID7 A
ID8 B
ID9 A
ID10 B
;
run;
proc print data = group;
	title 'Question 2: Group Data';
	footnote 'Read the group data in';
run;

/* Merge height and group by ID */
proc sort data = group out = sortedGroup;
	by ID;
run;
proc sort data = height_in out = sortedHeights;
	by ID;
run;
data group_heights;
	merge sortedGroup sortedHeights;
	by ID;
run;
proc print data = group_heights;
	footnote 'Merge the data from Group and Height';
run;

/* Summary statistics by group */
proc means data = group_heights n mean stddev;
	var height;
	class group;
	footnote 'Summary Statistics for Height and Group';
run;
