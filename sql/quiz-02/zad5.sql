-- 1. Podać nazwy i adresy firm, które kupiły od  „Naszej firmy” każdy z towarów podanych w tabeli:

DROP TABLE IF EXISTS TabDzielnik;
SELECT TOWARY.Symbol INTO TabDzielnik FROM TOWARY
WHERE TOWARY.Symbol IN( '007', '009', '059')
GROUP BY TOWARY.Symbol;
SELECT * FROM TabDzielnik;

DROP TABLE IF EXISTS TabDzielna;
SELECT FIRMY.Nr, DOKUMENTY.NrNabywcy, FIRMY.Nazwa, FIRMY.Ulica, FIRMY.KodMjc, TOWARY.Symbol INTO TabDzielna
FROM FIRMY 
INNER JOIN ( DOKUMENTY 
INNER JOIN ( POZYCJEDOKUMENTU 
INNER JOIN TOWARY
ON POZYCJEDOKUMENTU.SmbTow=TOWARY.Symbol) 
ON DOKUMENTY.NrFaktury=POZYCJEDOKUMENTU.NrFaktury AND DOKUMENTY.NrSprzedawcy=POZYCJEDOKUMENTU.NrSprzedawcy) 
ON FIRMY.Nr=DOKUMENTY.NrNabywcy
WHERE DOKUMENTY.NrSprzedawcy=0
GROUP BY FIRMY.Nr, DOKUMENTY.NrNabywcy, FIRMY.Nazwa, FIRMY.Ulica, FIRMY.KodMjc, TOWARY.Symbol;
SELECT * FROM TabDzielna;

SELECT DISTINCT Firmy.Nr, Firmy.nazwa, Firmy.Ulica, Firmy.KodMjc
FROM [TabDzielna] AS r1 
INNER JOIN Firmy 
ON r1.NrNabywcy = Firmy.nr
WHERE (NOT EXISTS (SELECT *
FROM [TabDzielnik]
WHERE NOT EXISTS (SELECT *
FROM [TabDzielna] AS r2
WHERE (r1.NrNabywcy=r2.NrNabywcy) and  (r2.Symbol=[TabDzielnik].Symbol ))))