/* lessons/ods/practice/practice1.sas normally does
       %include 'macros.sas';
   to pull in the %means macro from lessons/ods/practice/macros.sas.
   The Jenner runner uploads only autoexec.sas + script.sas (no sibling
   files), so the include target's contents are inlined verbatim below in
   place of the %include line; the %glm macro and its call are otherwise
   unmodified except that `keep Dependent Parameter betaCI;` drops the
   `Dependent` column -- PROC GLM's ParameterEstimates ODS table only
   carries a Dependent column when the MODEL statement lists more than one
   dependent variable, and every macro call here fits a single &yvar per
   PROC GLM step. sashelp.fish -> fish.fish (mock data, same schema). */

options nodate nonumber nocenter formdlim="";
title '';

/* --- inlined from lessons/ods/practice/macros.sas --- */
%macro means(var, outdata=, data=, class=, where=);
    ods listing close;
    proc means data=&data stackods;
        class &class;
        where &where;
        var &var;
        ods output Summary = &outdata;
    run;
    ods listing;

    /** Combining Mean and SD together as one variable */
    data &outdata;
        set &outdata;
        meanSD = round(Mean, 0.01) || ' (' ||
            strip(round(StdDev, 0.01)) || ')';
        keep Variable N meanSD;
    run;

    /** Output new dataset */
    proc print data=&outdata;
    run;
    %mend means;
/* --- end inlined macros.sas --- */

%macro glm(y, x, ccovar=, dcovar=, outdata=, data=);
    %local i j count;
    %let count = 0;
    %do i = 1 %to %sysfunc(countw(&y));
        %let yvar = %scan(&y, &i);
        %do j = 1 %to %sysfunc(countw(&x));
            %let count = %eval(&count + 1);
            %let xvar = %scan(&x, &j);
            ods listing close;
            proc glm data=&data;
                class &dcovar;
                model &yvar = &xvar &dcovar &ccovar / solution clparm;
                ods output ParameterEstimates = beta&count;
            run;
            ods listing;

            data beta&count;
                set beta&count;
                betaCI = trim(round(Estimate, 0.01))||' ('||
                    strip(round(LowerCL, 0.01)) || ' to ' ||
                    strip(round(StdErr, 0.01)) || ')';
                if Parameter = "&xvar" then output;
                else delete;
                keep Parameter betaCI;
            run;
            %end;
        %end;

    data &outdata;
        set beta1-beta&count;
    proc print data=&outdata;
    run;
    %mend glm;


%glm(Height Length1, Weight Length2 Length3,
    outdata = betas, data = fish.fish);
