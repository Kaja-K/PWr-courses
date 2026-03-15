
CREATE or alter VIEW SUMA_FAKTUR AS
SELECT
NrFaktury,
SUM(p.Iloœæ * p.CenaNetto) AS Kwota
FROM
POZYCJEDOKUMENTU p
GROUP BY NrFaktury;

go

--podzapytania skalarne

select nrFaktury, kwota, 
   (
   select avg(kwota) from SUMA_FAKTUR
   ) as œrednia_Kwota
from SUMA_FAKTUR

select nrFaktury, kwota, 
   360 as œrednia_Kwota
from SUMA_FAKTUR

select nrFaktury, kwota
from SUMA_FAKTUR
where Kwota >= ( select avg(kwota) from SUMA_FAKTUR )
;





--podzapytanie z IN
select * from DOKUMENTY d
where d.nrfaktury IN
(
select top3_faktur.NrFaktury
from 
(
select top  3 nrfaktury, kwota
from SUMA_FAKTUR
order by Kwota desc
) as top3_faktur
)


--podzapytanie z ANY
select * from SUMA_FAKTUR s
Where s.Kwota > ANY
(
select top3_faktur.kwota
from 
(
select top  3 nrfaktury, kwota
from SUMA_FAKTUR
order by Kwota desc
) as top3_faktur
)

--podzapytanie z ALL

select * from SUMA_FAKTUR s
Where s.Kwota >= ALL
(
select top3_faktur.kwota
from 
(
select top  3 nrfaktury, kwota
from SUMA_FAKTUR
order by Kwota desc
) as top3_faktur
)












--dzielenie

--zad dodatkowe nr 8
--ZnaleŸæ towary, które by³y u nas kupowane przez ka¿dego z klientów z województwa opolskiego

drop table dzielnik;
Select f.Nr as Y
into Dzielnik 
from Firmy f inner join MIEJSCOWOŒCI m on f.KodMjc=m.Kod
inner join WOJEWÓDZTWA w on m.KodWoj=w.Kod
where w.nazwa='opolskie';

drop table dzielna;
select t.Nazwa AS X, f.Nr AS Y
into Dzielna
from TOWARY t inner join POZYCJEDOKUMENTU p on t.Symbol=p.SmbTow
inner join DOKUMENTY d on p.NrSprzedawcy=d.NrSprzedawcy AND p.NrFaktury=d.NrFaktury
inner join FIRMY f on d.NrNabywcy=f.Nr;



select distinct X
from 	Dzielna as r1
where 	not exists 
		(select *
		 from 	Dzielnik
		 where not exists
				( select *
				  from 	 Dzielna as r2
				  where (r2.X=r1.X) and 
					  (r2.Y=Dzielnik.Y )));
--wynik: zbiór pusty
					  
					  
select * from dzielna;					  
delete from dzielnik;
insert into dzielnik values (698), (4058);

select distinct X
from 	Dzielna as r1
where 	not exists 
		(select *
		 from 	Dzielnik
		 where not exists
				( select *
				  from 	 Dzielna as r2
				  where (r2.X=r1.X) and 
					  (r2.Y=Dzielnik.Y )));