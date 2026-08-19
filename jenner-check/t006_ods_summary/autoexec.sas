/* cap input rows for the captured run */
options obs=100;

/* sashelp.fish is not shipped by this Jenner deployment (verified: PROC
   CONTENTS data=sashelp.fish -> "Dataset not found"; sashelp.class/cars/heart
   are present). Substituting a small inline mock with the same schema as the
   real SAS sashelp.fish sample (Species Weight Length1 Length2 Length3 Height
   Width) in a "fish" library; script.sas below references fish.fish in place
   of sashelp.fish. */
libname fish "%sysfunc(pathname(work))";

data fish.fish;
  length Species $10;
  input Species $ Weight Length1 Length2 Length3 Height Width;
  datalines;
Bream 242.0 23.2 25.4 30.0 38.4 13.4
Bream 290.0 24.0 26.3 31.2 40.0 13.8
Bream 340.0 23.9 26.5 31.1 39.8 15.1
Bream 363.0 26.3 29.0 33.5 38.0 13.3
Bream 430.0 26.5 29.0 34.0 36.6 15.1
Bream 450.0 26.8 29.7 34.7 39.2 14.2
Bream 500.0 26.8 29.7 34.5 41.1 15.3
Roach 40.0 12.9 14.1 16.2 25.6 14.0
Roach 69.0 16.5 18.2 20.3 26.1 13.9
Roach 78.0 17.5 18.8 21.2 26.3 13.7
Roach 87.0 18.2 19.8 22.2 28.0 15.1
Roach 120.0 19.4 21.0 23.7 25.8 13.9
Roach 150.0 20.4 22.0 24.7 23.5 15.2
Roach 197.0 23.5 25.6 27.0 24.3 15.7
Perch 5.9 7.5 8.4 8.8 20.3 20.1
Perch 32.0 12.5 13.7 14.7 24.3 18.6
Perch 40.0 13.8 15.0 16.0 24.0 18.6
Perch 51.5 15.0 16.2 17.2 26.7 19.1
Perch 70.0 15.7 17.4 18.5 24.8 19.6
Perch 100.0 16.2 18.0 19.2 27.2 20.1
Perch 110.0 18.2 19.8 21.5 26.2 19.8
Perch 150.0 18.8 20.0 21.0 22.5 15.3
Perch 197.0 22.0 23.4 25.2 25.4 17.0
Perch 218.0 23.0 24.7 26.5 26.4 17.7
Perch 300.0 24.0 26.0 29.0 28.7 18.2
Pike 200.0 30.0 32.3 34.8 16.0 9.7
Pike 300.0 31.7 34.0 37.8 15.1 11.0
Pike 300.0 32.7 35.0 38.8 15.1 11.0
Pike 300.0 34.8 37.3 39.8 15.1 11.3
Pike 430.0 35.5 38.0 40.5 18.0 11.3
Pike 456.0 40.0 42.5 45.5 16.0 9.5
Smelt 6.7 9.3 9.8 10.8 16.1 9.7
Smelt 7.5 10.0 10.5 11.6 17.0 10.0
Smelt 7.0 10.1 10.6 11.6 14.9 9.9
Smelt 9.7 10.4 11.0 12.0 18.3 11.5
Smelt 9.8 10.7 11.2 12.4 16.8 10.3
Smelt 8.7 10.8 11.3 12.6 15.7 10.2
Smelt 10.0 11.3 11.8 13.1 16.9 9.8
;
run;
