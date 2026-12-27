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

/* 1. Call execute */
data _null_;
    set demo end=eof;
    if _n_=1 then call execute('proc format; value visit');
    call execute(cats(AVISITN)||' = '||quote(cats(AVISIT)));
    if eof then call execute('; run;');
run;

/* 4. Filename, just one of the option, not suggested to use. */
proc sql;
    create table fmt as
        select distinct AVISITN
             , quote(cats(AVISIT)) as AVISIT
        from demo
        order by AVISITN
        ;
quit;

filename code temp;
data _null_;
    file code;
    set fmt;
    if _n_=1 then put +4 'value visit';
    put +14 AVISITN ' = ' AVISIT;
run;

proc format;
    %inc code / source2;
    ;
run;

proc print data=fmt; run;
data chk; do v=1 to 4; l=put(v, visit.); output; end; run;
proc print data=chk; run;
