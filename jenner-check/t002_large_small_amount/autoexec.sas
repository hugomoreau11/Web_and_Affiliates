options obs=100; /* cap input rows for the captured run */
options validvarname=any; /* Enterprise Guide default; the script uses name literals such as 'Total Apps'n */

/* sample stand-ins for the tables the script reads: the Dec 2019 apps
   table and the DW.LOAN table (DW is pointed at WORK for this run) */
libname dw (work);

data WORK.ALL_APPS_DEC2019_0001;
	input BRACCTNO : $8. SSN : $9. renew_bracctno : $8. old_AmtPaidLast
		  APPYRMONTH ENTYRMONTH TOTALAPPS PREAPPROVED_FLAG BOOKED
		  TOTALAPPCOST TOTALLOANCOST COSTPERLOAN ClassTranslation : $12.;
	datalines;
B0001 123456789 . . 201912 201912 1 1 1 25 40 65 Direct
B0002 12345 B0099 300 201912 201912 1 1 1 25 55 80 Direct
B0003 987654321 . . 201912 201912 1 0 0 25 0 0 Indirect
B0004 4567 . . 201912 201912 1 1 1 25 30 55 Indirect
B0005 555443333 B0098 500 201911 201911 1 1 1 25 45 70 Direct
;
run;

data dw.LOAN;
	input BRACCTNO : $8. NETLOANAMOUNT;
	datalines;
B0001 1800
B0002 3500
B0004 2200
B0005 2900
;
run;
