/* Kategoryzacja samochodow wg ceny - PG1.sas */
data Basic Luxury Extra_Luxury;
    set sashelp.cars;
    length car_category $12;
    if MSRP <= 40000 then do;
        Cost_Group = 1;
        car_category="Basic";
        output Basic;
    end;
    else if MSRP <= 60000 then do;
        Cost_Group = 2;
        car_category="Luxury";
        output Luxury;
    end;
    else do;
        Cost_Group = 3;
        car_category="Extra Luxury";
        output Extra_Luxury;
    end;
run;

/* Filtrowanie SUV do 30000 */
data suv_upto_30000;
    set sashelp.cars;
    where type = "SUV" and msrp <= 30000;
run;

proc print data=suv_upto_30000;
    title "SUV do 30000";
run;

proc print data=Basic(obs=10);
    title "Samochody Basic (MSRP <= 40000)";
run;

proc means data=Basic n mean min max;
    var msrp;
    title "Statystyki MSRP - kategoria Basic";
run;

proc means data=sashelp.cars n mean min max;
    class type;
    var msrp;
    title "Statystyki MSRP wg typu pojazdu";
run;
