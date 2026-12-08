*** CHANGE ONLY WHEN ROSTER FILE CHANGES ------------------------- ***;
%LET ROSTER_LOC =
"\\rmc.local\dfsroot\Dept\Marketing\Analytics\GEO\FOR SAS\BranchRoster.xlsx";

data _null_;
	call symput("importfile",
		"WORK.final_set_20210801");
run;

PROC SQL;
   CREATE TABLE WORK.LEADS AS
   SELECT *
      FROM WORK.final_set_20210801 t1;
QUIT;

DATA LEADS_2;
	SET LEADS;
	LENGTH APPYRMONTH 6.;
	APPDATE_SAS = 'ApplicationEnterDate'N;
	APPMONTH = month(datepart(APPDATE_SAS));
	APPYEAR = year(datepart(APPDATE_SAS));

	IF APPMONTH < 10 THEN APPYRMONTH = CAT(APPYEAR, '0', APPMONTH);
	ELSE APPYRMONTH = CAT(APPYEAR, APPMONTH);

	if Branch in ('0301' '0160' '0309' '0118' '0126' '0308') and 
			leaddate > '11may2021'd and
			affiliate = 'DOT' or 
		state = 'SC' and 
			leaddate > '06jun2021'd and 
			affiliate = 'DOT' or
		state in ('NM' 'VA' 'WI') and 
			leaddate > '20jun2021'd and
			affiliate = 'DOT' or
		state in ('NC' 'MO' 'TN') and 
			leaddate > '27jul2021'd and
			affiliate = 'DOT'
		then affiliate = 'API';
	TOTALAPPS = APP;
RUN;

proc sort
	data = LEADS_2 out = LEADS;
	by descending ApplicationEnterDate;
RUN;

proc sort
	data = LEADS nodupkey out = APPS_2;
	by ssn;
RUN;
