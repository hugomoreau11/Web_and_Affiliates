options obs=100; /* cap input rows for the captured run */

/* sample stand-in for the ALL_LEADS_3 table the script expects */
data ALL_LEADS_3;
	input SOURCE & $20. LEADSTATE : $2. LEADYRMONTH ENTYRMONTH BOOKED_MONTH
		  LEADMONTH TOTALLEADS PREAPPROVED_FLAG BOOKED NETLOANAMOUNT;
	datalines;
Web Leads  SC 202004 202004 4 4 1 1 1 1500
Web Leads  SC 202004 202004 4 4 1 0 0 0
Web Leads  SC 202004 202003 4 4 1 1 1 2200
Web Leads  TX 202004 202004 4 4 1 1 1 3000
Web Leads  TX 202004 202004 4 4 1 0 0 0
Web Leads  NM 202004 202004 4 4 1 1 0 0
Web Leads  NM 202003 202003 3 3 1 1 1 1800
LendingTree  TX 202004 202004 4 4 1 1 1 2500
;
run;
