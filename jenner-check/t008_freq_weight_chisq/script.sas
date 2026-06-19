/*************************************************************************************************
Practice: Test for a Difference Between Proportions

This code is posted for your benefit; however, I highly recommend that you practice typing your
own SAS programs as well. With the SAS programming language, as with all new languages, immersion
seems to be the best way to learn.

*************************************************************************************************/

/*
Run the following data step to create the practice 1 data set, which contains information about
participants soda preference (Coke or Pepsi) and pet preference (dogs or cats).
*/
data practice1;
	input soda $ animal $ weight;
datalines;
Coke Dog 78
Coke Cat 22
Pepsi Dog 36
Pepsi Cat 64
;
run;


/*
Use the FREQ procedure with the CHISQ option to test for a difference in the distribution of
favorite pets by favorite soda. The WEIGHT statement supplies the cell counts.
*/
proc freq data = practice1;
	tables soda*animal / chisq;
	weight weight;
run;
