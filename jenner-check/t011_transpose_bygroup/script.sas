/* ============================================================================
Introduction to By-Group Processing

A common question with long-format, irregularly-spaced longitudinal data is
"how many observations does each participant have?". This bundle works that
question with PROC TRANSPOSE and with FIRST./LAST. by-group processing.

This code is posted for your benefit. However, I highly recommend that you
practice typing your own SAS programs as well. With the SAS programming
language, as with all new languages, immersion seems to be the best way to
learn.
============================================================================ */

data ds;
	input id days x;
	datalines;
	1 -12 0
	1 0 1
	1 24 1
	2 -3 0
	2 0 0
	2 117 1
	;
run;

proc print data = ds;
run;


* Reshape long to wide with PROC TRANSPOSE;
* ============================================================================;
proc transpose data = ds
	out = ds_wide (drop = _NAME_)
	prefix = x;
	by id;
	id days;
run;

proc print data = ds_wide;
run;


* Now answer the question with by-group processing instead;
* ============================================================================;
data ds_2;
	set ds;
	by id;
	if first.id = 1 then obs = 1;
	else obs + 1;
run;

proc print data = ds_2;
run;


* What's going on under the hood?;
* ============================================================================;
data ds_2;
	set ds;
	by id;
	if first.id = 1 then obs = 1;
	else obs + 1;

	if first.id = 1 then first = 1;
	else if first.id ^= 1 then first = 0;
	if last.id = 1 then last = 1;
	else if last.id ^= 1 then last = 0;
run;

proc print data = ds_2;
run;


* Use the last-observation flag to find the mean number of observations;
* ============================================================================;
data ds_2;
	set ds;
	by id;
	if first.id = 1 then obs = 1;
	else obs + 1;
	if last.id = 1 then last = 1;
run;

proc means data = ds_2;
	var obs;
	where last = 1;
run;
