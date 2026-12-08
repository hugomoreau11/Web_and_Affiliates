options obs=100; /* cap input rows for the captured run */

/* sample stand-in for the final_set_20210801 table the script reads */
data WORK.final_set_20210801;
	input ssn : $9. Branch : $4. state : $2. affiliate : $4. leaddate : date9.
		  ApplicationEnterDate : datetime20. APP;
	format leaddate date9. ApplicationEnterDate datetime20.;
	datalines;
111223333 0301 SC DOT 15may2021 16may2021:10:00:00 1
111223333 0301 SC DOT 20may2021 21may2021:11:30:00 1
222334444 0160 NM DOT 25jun2021 26jun2021:09:15:00 1
333445555 0555 NC DOT 28jul2021 29jul2021:14:45:00 1
444556666 0555 TX WEB 03aug2021 04aug2021:08:05:00 1
555667777 0309 SC DOT 02may2021 03may2021:16:20:00 1
;
run;
