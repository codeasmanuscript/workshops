/********************Macro practice with SAS practice Class database************/

/* NOTE: trimmed to the class-only macro section of
   lessons/macros/practice/macro-practice.sas (fits the anonymous-tier time
   budget); logic unmodified. */

proc contents data=sashelp.class;
run;

proc contents data=sashelp.class short;
run;

proc print data=sashelp.class;
run;

/*Example of a simple macro variable*/

%let var = height age;
proc glm data=sashelp.class;
	model weight = &var;
run;

proc glm data=sashelp.class;
	class sex;
	model &var = weight sex;
run;


/*Example of a simple macro*/

%macro means(vars, class=, data=);
    proc means data=&data;
        var &vars;
        class &class;
    run;
    %mend means;

%let vars = height weight age;

%means(&vars, class = sex, data = sashelp.class);


/*Example of a slightly more complex macro*/

%macro glm(y, x, class=, data= );
    proc glm data=&data;
        class &class;
	model &y = &x &class;
    run;
    %mend glm;

%let y = height age;

%glm(&y, weight, class = sex, data = sashelp.class);


%macro lesley(y, x, data= );
    proc reg data=&data;
	model &y = &x;
    run;
    %mend lesley;

%let y = height age;

%lesley(&y, weight, data = sashelp.class);


/***Other tasks with macros***/

/*Creating new variables*/
data newvar; set sashelp.class;
	BMI = 703*(weight/(height**2)); /*height is inches so must multiply by 703*/
	run;

proc print data = newvar;
run;


/*Transforming variables*/
/*Must have '.' in between x and rest of your variable name so the macro knows what the end
of the argument is*/
%macro transform(x);
	&x.log= log(&x);
	&x.sqrt= sqrt(&x);
	&x._inv= 1/(&x);
%mend transform;

data transf; set newvar;
	%transform(age);
	%transform(height);
	%transform(weight);
	%transform(bmi);
	run;

proc print data=transf;
run;


/*Proc contents*/
%macro contents(db);
	proc contents data =&db short;
	run;
%mend contents;

%contents(sashelp.class);
%contents(newvar);
%contents(transf);

/*Proc print*/
%macro print(db);
	proc print data =&db (obs=10);
	run;
%mend print;

%print(sashelp.class);
%print(newvar);
%print(transf);
