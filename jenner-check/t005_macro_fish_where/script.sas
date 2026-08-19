/*************Macro practice with fish database******************/

/* NOTE: trimmed to the fish/WHERE-macro section of
   lessons/macros/practice/macro-practice.sas (fits the anonymous-tier time
   budget; the class-only first half ships separately as t004_macro_practice).
   sashelp.fish -> fish.fish (mock data, same schema); logic otherwise
   unmodified -- both %means call sites here already supply where=, so no
   guard is needed (unlike t003, which exercises a call site with no
   where=). */

proc contents data=fish.fish short;
run;

proc print data=sashelp.class;
run;


%macro means(vars, where=, class=, data=);
    proc means data=&data;
		where &where;
		var &vars;
        class &class;
    run;
    %mend means;

%let daiva = Length1 Length2 Length3;
%let luke = Weight Height age;

%means(&daiva, where = Weight < 200,
    class = Species, data = fish.fish);

%means(&luke, data = sashelp.class, where = age = 14 and sex = "M");


/***Checking model fit, for males*/
/*Regular Code*/
proc sgplot data=sashelp.class;
    scatter x=height y=weight;
    where sex = "M";
run;

/*Macro*/
%macro sgplot(x, y, where=, data=);
    proc sgplot data=&data;
        scatter x=&x y=&y;
        where &where;
    run;
    %mend sgplot;

%sgplot(height, weight, where = sex = "M" , data = sashelp.class);
%sgplot(height, weight, where = sex = "F" , data = sashelp.class);



/***Linear regression
    Regular code:
Run a linear regression and output residual and predicted terms in a new dataset*/
proc reg data=sashelp.class;
    model height=weight age;
    where sex = "M";
run;
quit;


/****Linear regression
    Macro code:
Run a linear regression and output residual and predicted terms in a new dataset*/
%macro reg(y, x, where=, data=);
    proc reg data=&data;
        model &y = &x;
        where &where;
    run;
    quit;
    %mend reg;


%reg(height, weight age, where = sex = "M" , data = sashelp.class);
