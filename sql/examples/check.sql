drop table Pracownicy;
CREATE TABLE Pracownicy (
kod char(4) PRIMARY KEY, --2 litery i 1 cyfra i 1 dowolny znak
Imiê VarChar(30) NOT NULL  CHECK (len(Imiê) > 0), -- zaczyna siê od litery
[Kod pocztowy] Char(6), -- kod pocztowy z myœlnikiem
wiek smallint,  --pomiêdzy 18 a 122
[Data zatrudnienia] datetime, --tylko z ostatniego roku
adres varchar(50), --zawiera napis 'ul.'
[kategoria prawa jazdy] char(2) --z listy AM A B1 B BE T
);


/*
tutaj dodamy powy¿sze warunki i przetestujemy je przez wstawianie wierszy

*/



select top 100 * from Pracownicy;
	 