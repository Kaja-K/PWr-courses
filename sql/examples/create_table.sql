--Skrypt prezentuje sk³dniê i potencjalne problemy dla poleceñ CREATE TABLE oraz INSERT INTO
--Autor: dr in¿. Micha³ Jarema, 1-10-2021


DROP TABLE Sprzeda¿;
DROP TABLE Klienci;
DROP TABLE Przedmioty;
--jeœli któraœ z tabel nie istnieje, to DROP poka¿e b³¹d, ale uruchamianie skryptu pójdzie dalej



CREATE TABLE Klienci (
Numer SmallInt PRIMARY KEY,
Nazwisko Char(30) NOT NULL,
[Kod pocztowy] Char(6),
CONSTRAINT nazwisko_niepuste CHECK (len(nazwisko) > 0)
);




INSERT INTO Klienci VALUES (1, 'Osoba 1', 'Kod 1');

--- Metoda 1a
INSERT INTO Klienci
VALUES (2, 'Osoba 2', NULL);

--b³¹d, nie podano wartoœci dla kodu pocztowego (skrypt nie zacznie siê uruchamiaæ)
--INSERT INTO Klienci
--VALUES (3, 'Osoba 3');

--- Metoda 2a
INSERT INTO Klienci (Numer, Nazwisko)
VALUES (4, 'Osoba 4');
--- Metoda 2b
INSERT INTO Klienci (Nazwisko, Numer)
VALUES ('Osoba 5', 5);
--- Metoda 2c
INSERT INTO Klienci ([Kod Pocztowy], Nazwisko, Numer)
VALUES (NULL, 'Osoba 6', 7);


-- b³¹d naruszenia unikalnoœci klucza w drugim dodawanym wierszu. ¯aden z 2 wierszy nie zostanie dodany. Ten b³¹d nie zatrzyma uruchamiania skryptu.
INSERT INTO
Klienci
VALUES
(10, 'Osoba 10', '53-333'),
(7, 'Osoba 11', '53-333'); 


--Tutaj te¿ ¿aden z 2 wierszy nie zostanie dodany.
INSERT INTO 
Klienci( Numer,Nazwisko, [Kod Pocztowy] )
VALUES
(11, 'Osoba 11', '53-333'),
(11, 'Osoba 11', '53-333'); 

INSERT INTO Klienci
VALUES (12, '', '53-333'); -- b³¹d: puste nazwisko - z³amanie regu³y check

INSERT INTO Klienci
VALUES (111, 'Osoba 111', '53-3333'); -- b³¹d: String or binary data would be truncated. Bo '53-3333' nie zmieœci siê w char(6)

select top 100 * from Klienci;
-----------------------------------------------------
CREATE TABLE Przedmioty (
Kod Char(20) PRIMARY KEY,
Nazwa Char(25) NOT NULL
);

--b³¹d, tylko jeden klucz g³ówny a nie trzy: (przy takim b³êdzie skrypt nie zacznie siê uruchamiaæ)
--CREATE TABLE Sprzeda¿ (
--[Numer Klienta] SmallInt PRIMARY KEY,
--[Kod Przedmiotu] Char(6) PRIMARY KEY,
--Data DATETIME PRIMARY KEY,
--Ocena Real
--);

CREATE TABLE Sprzeda¿ (
[Numer Klienta] SmallInt,
[Kod Przedmiotu] Char(20),
Data DATETIME,
Cena Real,
CONSTRAINT PK_Sprzeda¿ PRIMARY KEY ([Numer Klienta],[Kod Przedmiotu], Data)
);

INSERT INTO Przedmioty VALUES ('Z0397a', 'Kosiarka');

INSERT INTO Sprzeda¿
([Numer Klienta], [Kod Przedmiotu], Data)
VALUES
(1, 'Z0397a', '2020-10-22');

-- dodanie powi¹zañ tabel, kolumny powi¹zane musz¹ mieæ dok³adnie ten sam typ
-- powi¹zanie siê nie uda równie¿ gdy w s¹ odwo³ania do nieistniej¹cych wierszy
ALTER TABLE Sprzeda¿
ADD FOREIGN KEY ([Numer Klienta]) REFERENCES Klienci(Numer),
FOREIGN KEY ([Kod Przedmiotu]) REFERENCES Przedmioty(Kod);

--b³¹d, naruszenie klucza obcego
INSERT INTO Sprzeda¿
([Numer Klienta], [Kod Przedmiotu], Data)
VALUES
(1, 'kod_nieistniej¹cy', '2020-10-22');


