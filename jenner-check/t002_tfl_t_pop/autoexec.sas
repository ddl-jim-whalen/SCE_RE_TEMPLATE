/* cap input rows for the captured run */
options obs=100;
/* stand-ins for what domino.sas provides: libraries, program name, results path */
libname adam ".";
libname metadata ".";
libname tfl ".";
%let __prog_name = t_pop;
data adam.adsl;
  length usubjid $12 actarm $24 sex $1;
  input usubjid $ actarm & $24. sex $ age;
  datalines;
01-001  Placebo                  F  64
01-002  Placebo                  M  83
01-003  Placebo                  F  58
01-004  Placebo                  M  71
01-005  Xanomeline Low Dose      M  71
01-006  Xanomeline Low Dose      F  66
01-007  Xanomeline Low Dose      F  77
01-008  Xanomeline Low Dose      M  59
01-009  Xanomeline High Dose     F  58
01-010  Xanomeline High Dose     M  81
01-011  Xanomeline High Dose     F  74
01-012  Xanomeline High Dose     M  62
01-013  Screen Failure           M  70
;
run;
data metadata.t_pop;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 $80;
  DisplayName = "Table 14.1.1";
  DisplayTitle = "Summary of Demographic Characteristics";
  Title1 = "Safety Population";
  Footer1 = "n = number of subjects";
  Footer2 = "Percentages are based on the number of subjects in each arm";
  Footer3 = "Source: ADSL";
run;
/* share/macros/tfl_metadata.sas, as in the repo */
%macro tfl_metadata();
	data metadata;
		set metadata.&__prog_name.;
	run;

	** create macro variables for all variable names;
	data _null_;
		set metadata;

		* numeric variables;
		array xxx{*} _numeric_;
		do i =1 to dim(xxx);
			call symput(vname(xxx[i]),xxx[i]);
		end;

		* character variables;
		array yyy{*} $ _character_;
		do i =1 to dim(yyy);
			call symput(vname(yyy[i]),yyy[i]);
		end;
	run; 
%mend;
