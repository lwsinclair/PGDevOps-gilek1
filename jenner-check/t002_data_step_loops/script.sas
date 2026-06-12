/* Przetwarzanie w petlach - PG2.sas */

/* Petla DO */
data petlaDo;
    do i=1 to 10;
        los=rand("integer",1,100);
        output;
    end;
run;

/* Petla DO WHILE */
data doWhile;
    i = 1;
    do while(i<=10);
        los=rand("integer",1,100);
        output;
        i=i+1;
    end;
run;

/* Petla DO UNTIL */
data doUntil;
    i=1;
    do until(i>10);
        los=rand("integer",1,100);
        output;
        i=i+1;
    end;
run;

/* Petla DO z lista wartosci */
data doList;
    do miesiac="Styczen", "Luty", "Marzec";
        los=rand("integer",1,100);
        output;
    end;
run;

proc print data=petlaDo;
    title "Petla DO (1 do 10)";
run;

proc print data=doList;
    title "Petla DO z lista miesiecy";
run;

/* Funkcje tekstowe - PG2.sas */
data test_strings;
    length imie imie2 nazwisko $20;
    imie="Katarzyna";
    imie2 = "Barbara";
    nazwisko = "Kowalska";
    fullname = cat(imie, imie2, nazwisko);
    fullname2 = imie || imie2 || nazwisko;
    fullname3 = catx(" ",imie, imie2, nazwisko);
run;

proc print data=test_strings;
    title "Laczenie napisow (CAT/CATX)";
run;
