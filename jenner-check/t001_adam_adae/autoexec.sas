/* cap input rows for the captured run */
options obs=100;
/* stand-in for the libraries domino.sas defines: SDTM and ADAM */
libname sdtm ".";
libname adam ".";
data sdtm.dm;
  length usubjid $12 actarm $24 sex $1;
  input usubjid $ actarm & $24. sex $ age;
  datalines;
01-001  Placebo                  F  64
01-002  Xanomeline Low Dose      M  71
01-003  Xanomeline High Dose     F  58
01-004  Placebo                  M  83
;
run;
data sdtm.ae;
  length usubjid $12 aeterm $20;
  input usubjid $ aeterm $ aestdy;
  datalines;
01-001  HEADACHE   5
01-001  NAUSEA     40
01-002  DIZZINESS  13
01-003  RASH       170
01-004  FATIGUE    161
;
run;
data sdtm.ex;
  length usubjid $12;
  input usubjid $ visitnum exdose;
  datalines;
01-001  3  54
01-001  4  54
01-002  4  81
01-003  12 81
01-004  12 0
;
run;
proc sort data=sdtm.ex; by usubjid visitnum; run;
data adam.adsl;
  set sdtm.dm;
run;
