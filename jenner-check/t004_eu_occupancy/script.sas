/* Dane o noclegach turystycznych w Europie - PG1cw.sas */
/* Dane przykladowe zamiast pg1.eu_occ */
data work.eu_occ;
    infile datalines delimiter=',';
    input Country :$20. YearMon :$7. Hotel ShortStay Camp;
    datalines;
Poland,2017-01,45000,12000,3500
Poland,2017-02,48000,11000,2000
Poland,2017-07,90000,25000,18000
Germany,2017-01,120000,30000,5000
Germany,2017-07,200000,55000,35000
France,2017-01,150000,40000,8000
France,2017-07,280000,75000,50000
Czech Republic,2017-01,35000,9000,1500
Czech Republic,2017-07,70000,18000,12000
;
run;

/* Konwersja dat i obliczenie sumy - PG1cw.sas */
data eu_occ_total;
    set work.eu_occ;
    /* konwersja z tekstu na liczbe: funkcja input */
    Year = input(substr(YearMon,1,4), 4.);
    Month = input(substr(YearMon,6,2), 2.);
    ReportDate = MDY(Month,1,Year);
    Total = sum(Hotel, ShortStay, Camp);
    format Hotel ShortStay Camp Total comma17. ReportDate monyy7.;
    keep Country Hotel ShortStay Camp ReportDate Total;
run;

proc print data=eu_occ_total;
    title "Noclegi turystyczne w Europie";
run;

proc means data=eu_occ_total n sum mean;
    class Country;
    var Total;
    title "Lacznie noclegow wg kraju";
run;
