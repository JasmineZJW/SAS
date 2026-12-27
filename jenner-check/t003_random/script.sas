/* Different ways to generate the integer random numbers */

/* Define user-specific function to obtain the random numbers */
proc fcmp outlib=work.myfunc.sample;
    function RandBetween(min, max);
    return (min + floor((1 + max - min) * rand("uniform")));
    endsub;
run;

options cmplib=work.myfunc;

data RandInt;
   do i = 1 to 100;
      x2 = RandBetween(1, 100);
      output;
   end;
run;

/* Define a SAS macro */
%macro RandBetween(min, max);
   (&min + floor((1+&max-&min)*rand("uniform")))
%mend;

data RandInt;
   do i = 1 to 100;
       x = %RandBetween(1, 10);
       output;
   end;
run;

