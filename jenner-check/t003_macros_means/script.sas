/**
    SAS code showing the use of a simple macro
    */

/* NOTE: sashelp.fish -> fish.fish (mock data, same schema). The %means
   macro's `where &where;` is guarded with the standard SAS optional-filter
   idiom (%if %length(&where)) so the second call below -- which supplies no
   where= -- doesn't emit a bare `where ;` (an empty WHERE clause is a hard
   syntax error in real SAS 9.4 too; the source script's unguarded WHERE
   only happens to "work" there because both of its actual call sites always
   pass a where=, but this trimmed excerpt exercises the no-where= path, so
   the guard is added). Everything else is unmodified from
   lessons/macros/practice/code.sas. */

proc contents data=fish.fish;
run;


%macro means(vars, where=, class=, data=);
    proc means data=&data;
        var &vars;
        %if %length(&where) %then %do;
        where &where;
        %end;
        class &class;
    run;
    %mend means;

%let length = Length1 Length2 Length3;
%let others = Weight Height Width;

%means(&length, where = Weight < 200,
    class = Species, data = fish.fish);

%means(&others, class = Species, data = fish.fish);
