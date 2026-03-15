--zadanie 1
SELECT NrSprzedawcy, Nazwa, Telefon, Data, NrFaktury 
FROM Dokumenty 
INNER JOIN Firmy ON Dokumenty.NrSprzedawcy = Firmy.Nr

/*
order by NrNabywcy, Data, NrFaktury;
order by nrnabywcy DESC, Data DESC, nrfaktury DESC
select distinct nazwa, telefon
from firmy f
*/

--zadanie 2
select p.nrsprzedawcy, p.nrfaktury, nrpozycji, p.ilość, p.cenanetto, p.[ilość]*p.[cenanetto] as wartość
from dokumenty d 
inner join pozycjedokumentu p
on d.nrfaktury = p.nrfaktury and d.nrsprzedawcy = p.nrsprzedawcy

--zadanie 3
select p.nrfaktury, p.nrsprzedawcy, sum(p.[ilość]*p.[cenanetto]) as kwota
from dokumenty d 
inner join pozycjedokumentu p
on d.nrfaktury = p.nrfaktury and d.nrsprzedawcy = p.nrsprzedawcy
group by p.nrfaktury, p.nrsprzedawcy

--zadanie 4
SELECT NrNabywcy as Numer, firmy.nazwa, sum(POZYCJEDOKUMENTU.CenaNetto*POZYCJEDOKUMENTU.Ilość) AS Wartość
FROM ((DOKUMENTY 
INNER JOIN POZYCJEDOKUMENTU ON DOKUMENTY.NrFaktury=POZYCJEDOKUMENTU.NrFaktury)
INNER JOIN Firmy ON Dokumenty.NrNabywcy = Firmy.Nr) 
where Firmy.Nr != 0
GROUP BY NrNabywcy, nazwa
ORDER BY nazwa;

--zadanie 5
SELECT TOP 3 Towary.Symbol, Towary.Nazwa, sum(POZYCJEDOKUMENTU.CenaNetto*POZYCJEDOKUMENTU.Ilość) AS Wartość
FROM ((POZYCJEDOKUMENTU 
INNER JOIN TOWARY ON POZYCJEDOKUMENTU.SmbTow=TOWARY.Symbol)
INNER JOIN DOKUMENTY ON POZYCJEDOKUMENTU.NrFaktury=DOKUMENTY.NrFaktury) 
WHERE YEAR(DOKUMENTY.data)=1992 AND MONTH(DOKUMENTY.data)=8 AND NrNabywcy = 0
GROUP BY symbol, nazwa
ORDER BY Wartość DESC
-----
SELECT TOP 3 Towary.Symbol, Towary.Nazwa, Sum([Ilość]*[CenaNetto]) AS Kwota
FROM Towary 
INNER JOIN (PozycjeDokumentu 
INNER JOIN Dokumenty ON PozycjeDokumentu.NrFaktury=Dokumenty.NrFaktury AND PozycjeDokumentu.NrSprzedawcy=Dokumenty.NrSprzedawcy) ON Towary.Symbol=PozycjeDokumentu.SmbTow
WHERE Year(Dokumenty.Data)='1992' AND Month(Dokumenty.Data)='8' AND NrNabywcy=0
GROUP BY Towary.Symbol, Towary.Nazwa
ORDER BY Kwota DESC