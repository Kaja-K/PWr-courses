----------------------- Z³¹czenie 2 tabel -----------------------------------------
--przyk³ad: nag³ówek faktury
-- Wersja 1 - zalecana
SELECT d.NrSprzedawcy, f.Nazwa, d.[Data], d.NrFaktury
FROM DOKUMENTY AS d
INNER JOIN FIRMY f  --s³ówko AS mo¿na pomin¹æ
ON d.NrSprzedawcy = f.Nr;
-- Wersja 2
SELECT DOKUMENTY.NrSprzedawcy, FIRMY.Nazwa, DOKUMENTY.[Data], DOKUMENTY.NrFaktury
FROM DOKUMENTY
INNER JOIN FIRMY
ON DOKUMENTY.NrSprzedawcy = FIRMY.Nr;
-- Wersja 3 - niezalecane
SELECT NrSprzedawcy, Nazwa, [Data], NrFaktury
FROM DOKUMENTY
INNER JOIN FIRMY
ON NrSprzedawcy = Nr;

--teraz zróbmy 2 pierwsze zadania INNER JOIN



----------------------- Z³¹czenie wielu tabel -----------------------------------------
-- przyk³ad: etykiety adresowe z nazw¹ województwa
-- poni¿sze 4 sposoby s¹ równowa¿ne:
select f.Nazwa, f.Ulica, m.Nazwa, w.Nazwa
from FIRMY f, MIEJSCOWOŒCI m, WOJEWÓDZTWA w --przecinek to iloczyn kartezjañski, tzn. ka¿dy z ka¿dym, wiêc powstanie 267 * 55 * 16 wierszy
where f.KodMjc = m.kod and
      m.KodWoj = w.Kod;


select f.Nazwa, f.Ulica, m.Nazwa, w.Nazwa
from (FIRMY f inner join MIEJSCOWOŒCI m on f.KodMjc = m.kod)
             inner join  WOJEWÓDZTWA w on m.KodWoj = w.Kod;


select f.Nazwa, f.Ulica, m.Nazwa, w.Nazwa
from FIRMY f inner join (MIEJSCOWOŒCI m                           
             inner join  WOJEWÓDZTWA w on m.KodWoj = w.Kod) on f.KodMjc = m.kod;


select f.Nazwa, f.Ulica, m.Nazwa, w.Nazwa
from FIRMY f inner join MIEJSCOWOŒCI m on f.KodMjc = m.kod
             inner join  WOJEWÓDZTWA w on m.KodWoj = w.Kod;

			 

-----------------------------------------------------------------------------------------------
-------------------------- zadania ------------------------------------------------------------
-----------------------------------------------------------------------------------------------

-------------COUNT------------------------
-- liczba firm bez telefonu


------------------INNER JOIN----------------
-- dla ka¿dej miejscowoœci nazwa województwa
 
-- etykiety adresowe: nazwa firmy, ulica, miejscowoœæ

-- nazwy firm które coœ kupi³y (by³y nabywcami) poza 1992 r

-- nazwy firm które coœ sprzeda³y naszej firmie 

-- dla kazdego towaru, ile razy by³ sprzedawany przez nasz¹ firmê (w ilu pozycjach dokumentu wystapi³)

-- ile pozycji ma ka¿dy dokument z 1992 r.


-------------INNER JOIN wielu tabel-------
-- daty handlu pasztetem

-- miejscowoœci firm kupuj¹cych w czerwcu 1992



-----------OUTER JOIN--------------------------
-- czy jest dokument bez pozycji dokumentu?

-- czy s¹ województwa bez miast

-- liczba transakcji z ka¿d¹ firm¹



