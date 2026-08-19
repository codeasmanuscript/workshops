/**

    SAS ODS practice code

    */

/* NOTE: sashelp.fish -> fish.fish (mock data, same schema). The DATA step
   below references Std_Dev (Jenner's actual ODS OUTPUT column name for the
   stackods Summary table's standard-deviation statistic) in place of the
   source script's StdDev -- real SAS 9.4 names this column StdDev (no
   underscore; confirmed via SAS KB 46427), so this is a workaround for a
   Jenner naming bug (filed as a regression test), not a correction to the
   source script. The ANOVA section (`ods output Diff=... ModelANOVA=...`)
   is omitted -- both are documented PROC GLM ODS tables that Jenner's ODS
   OUTPUT capture currently drops (also filed as regression tests); the
   PROC MEANS summary and the Linear Regression ParameterEstimates sections
   are otherwise unmodified. */

proc contents data=fish.fish short;
run;

ods trace on;
proc means data=fish.fish stackods;
    ods output Summary = meansDS;
run;
ods trace off;

proc print data=meansDS;
run;

data meansDS (drop=Mean Std_Dev);
    set meansDS;
    rawMeanSD = Mean||' ('||
        Std_Dev||')';
    roundMeanSD = round(Mean, 0.01)||' ('||
        round(Std_Dev, 0.01)||')';
    striproundMeanSD = round(Mean, 0.01)||' ('||
        strip(round(Std_Dev, 0.01))||')';
run;

proc print data=meansDS;
run;

/** Linear Regression */
ods listing close;
ods trace on;
proc glm data=fish.fish;
    class Species;
    model Height = Length1 Species / solution;
    ods output ParameterEstimates = betas;
run;
ods trace off;
ods listing;

proc print data=betas;
run;

data betas;
    set betas;
    betaSE = round(Estimate, 0.01)||' ('||
        strip(round(StdErr, 0.01))||')';
    keep Parameter betaSE Probt;
run;

proc print data=betas;
run;
