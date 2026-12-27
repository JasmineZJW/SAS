/* sample input for the demo dataset the script reads */
data demo;
    input AVISITN AVISIT $20.;
    datalines;
1 Screening
2 Baseline
3 Week 4
4 Week 8
;
run;

/* 2. CNTLIN=option */
proc sql;
    create table fmt as
        select distinct 'visit' as FMTNAME
             , AVISITN as START
             , cats(AVISIT) as label
        from demo
        order by AVISITN
        ;
quit;

proc format library=work cntlin=fmt;
run;

data chk; do v=1 to 4; l=put(v, visit.); output; end; run;
proc print data=chk; run;
