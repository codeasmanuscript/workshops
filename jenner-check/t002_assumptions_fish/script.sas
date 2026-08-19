/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/* NOTE: sashelp.fish -> fish.fish (mock data, same schema) so this excerpt
   runs within the anonymous-tier time budget; logic otherwise unmodified
   from lessons/assumptions/practice/fish.sas (Model Fit / Residual
   Distribution / Residual Variance, then the log-transform section). */

proc contents data=fish.fish;
run;

/*1) Model Fit -- scatter plot*/
proc sgplot data=fish.fish;
scatter x=weight y=length1;
run;

/*2) Residual Distribution -- 2 step process:
Step 1: Run a linear regression and output residual and predicted terms in a new dataset*/
proc reg data=fish.fish;
model length1=weight;
output out=resid residual=r predicted=fit;
run;
quit;

/*Step 2: Plot the output of the new dataset*/
goptions reset=all;
proc univariate data=resid normal;
var r;
qqplot r / normal(mu=est sigma=est);
run;

/*3) Residual Variance -- linear regression and predicted plot*/
proc reg data=fish.fish;
model length1=weight / spec;
plot r.*p.;
run;
quit;


/*Log transforming variables*/
data new;
set fish.fish;
logWt = log(weight);
logLg=log(length1);
run;

/*Model Fit with transformed data*/
proc sgplot data=new;
scatter x=weight y=logLg;
run;

/*Residual Distribution with transformed data*/
proc reg data= new;
model logLg=logWt;
output out=resid residual=r predicted=fit;
run;
quit;

goptions reset=all;
proc univariate data=resid normal;
var r;
qqplot r / normal(mu=est sigma=est);
run;

/*Residual variance with transformed data*/
proc reg data=new;
model logLg=logWt;
plot r.*p.;
run;
quit;
