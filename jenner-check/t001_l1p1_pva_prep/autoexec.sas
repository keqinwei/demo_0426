/* cap input rows for the captured run */
options obs=100;
libname pmlr ".";
/* small stand-in for pmlr.pva_raw_data with the columns l1p1_s.sas reads */
data pmlr.pva_raw_data;
   length RECENCY_STATUS_96NK $1 HOME_OWNER $1 SES $1 URBANICITY $1;
   input control_number MONTHS_SINCE_LAST_PROM_RESP FILE_AVG_GIFT FILE_CARD_GIFT
         RECENCY_STATUS_96NK $ HOME_OWNER $ SES $ URBANICITY $ DONOR_AGE;
   datalines;
1 5 12.5 10 A H 1 U 45
2 8 20.0 15 F H 2 R 52
3 12 8.0 5 L U 3 S 38
4 3 15.5 12 E H 4 T 61
5 20 30.0 25 S U ? ? 47
6 7 10.0 8 N H 1 U 33
7 9 18.0 14 A U 3 R 70
8 2 25.0 20 F H 4 S 29
9 15 9.5 6 L H 2 T 55
10 11 14.0 11 E U ? U 41
;
run;
