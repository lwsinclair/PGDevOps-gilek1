/* Transpozycja kolumn - PG2.sas */

/* Prosta transpozycja */
proc transpose data=sashelp.class out=classT;
    id name;
    var Height Weight;
run;

proc print data=classT;
    title "Transpozycja sashelp.class (Height i Weight)";
run;

/* Transpozycja z grupowaniem (BY) */
proc sort data=sashelp.class out=classS;
    by sex age;
run;

proc transpose data=classS out=classTbySex;
    id name;
    var Height Weight;
    by sex;
run;

proc print data=classTbySex(obs=10);
    title "Transpozycja z grupowaniem BY Sex";
run;

/* Statystyki po transpozycji */
proc means data=sashelp.class n mean;
    class sex;
    var height weight;
    title "Srednie wzrost i waga wg plci";
run;
