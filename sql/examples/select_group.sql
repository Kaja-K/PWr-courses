drop table egzaminy;
CREATE TABLE Egzaminy (
 Nr smallint, 
 Kod char(6),
 Data DATETIME,
 Ocena Real CHECK (Ocena IN (2.0, 3.0, 3.5, 4.0, 4.5, 5.0, 5.5)), 
 CONSTRAINT PK_Egzaminy PRIMARY KEY (Nr,Kod, Data)
)

INSERT INTO Egzaminy(Nr,Kod,Data,Ocena) VALUES
(1,'MAT01', '2021/10/13',2.0),
(1,'MAT01', '2021/10/20',3.0),
(2,'MAT01', '2021/10/13',3.0),
(3,'MAT01', '2021/10/13',2.0),
(3,'MAT01', '2021/10/23',2.0),
(4,'MAT01', '2021/10/13',3.0),
(1,'FIZ02', '2021/10/22',5.5),
(2,'FIZ02', '2021/10/22',3.5),
(3,'FIZ02', '2021/10/22',5.5),
(4,'FIZ02', '2021/10/22',4.5),
(2,'ALG03', '2021/10/23',2.0),
(2,'ALG03', '2021/10/24',5.0),
(3,'ALG03', '2021/10/23',4.0),
(3,'ALG03', '2021/10/24',3.0),
(5,'ALG03', '2021/10/23',4.0),
(1,'BAZ04', '2021/10/30',5.0),
(2,'BAZ04', '2021/10/30',2.0),
(2,'BAZ04', '2021/10/31',2.0),
(3,'BAZ04', '2021/10/30',3.0),
(4,'BAZ04', '2021/10/30',4.0);

select * 
from egzaminy
order by nr asc;

-- Na powy¿szej bazie danych wykonamy nastêpuj¹ce kwerendy:

-- 1. numery studentów którzy: czegoœ nie zdali

-- 2. dla ka¿dego studenta Ile razy podchodzi³ do wszelkich egzaminów 

-- 3. dla ka¿dego studenta Ile ró¿nych przedmiotów zdawa³

-- 4. Przedmioty wed³ug liczby zdaj¹cych/prac malej¹co

-- 5. przedmioty i liczba unikalnych studentów

-- 6. liczba 2.0 z ka¿dego przedmiotu


-- 7. dla ka¿dego studenta i przedmiotu liczba podejœæ i ostateczne oceny (maks ocen z podejœæ)


-- 8. studenci którzy podchodzili wiêcej ni¿ raz do jakiegoœ przedmiotu

-- 9. Œrednia ocen ka¿dego studenta

-- 10. najlepszy student

