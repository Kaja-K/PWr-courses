drop table r1
drop table r2
drop table r3
drop table r2a
drop table r2b
drop table r2c
drop table r3a
drop table r3b
drop view k1
drop view k2
drop table grupa
drop table obiekt
drop table zwiedzila

--zadanie 1 
	/*a*/
		CREATE TABLE r1(
		A varchar(2),
		B varchar(2) 
		)

		CREATE TABLE r2(
		A varchar(2),
		B varchar(2)
		)
		INSERT INTO r1 VALUES ('a1','b1'), ('a1','b2'), ('a3','b3');
		INSERT INTO r2 VALUES ('a1','b1'), ('a2','b2'), ('a3','b4'), ('a2','b3') 
		select * from r1
		select * from r2

	/*b*/
		go
		create view K1 as 
			(SELECT * FROM r1) 
		UNION 
			(SELECT * FROM r2);
		go
		SELECT * INTO r3 
		FROM K1



-- zadanie 2
	/*a*/
		go
		create view K2 as 
			(SELECT * FROM r1) 
		INTERSECT 
			(SELECT * FROM r2);
		go
		SELECT * INTO r2a 
		FROM K2;
	/*b*/
		SELECT * INTO r2b 
		FROM r1 
		WHERE EXISTS 
			(SELECT * FROM r2 WHERE r1.A=r2.A AND r1.B=r2.B);
	/*c*/
		SELECT r1.* INTO r2c 
		FROM r1 INNER JOIN r2 ON r1.A=r2.A AND r1.B=r2.B

-- zadanie 3
	/*a*/
		SELECT * INTO r3a
		FROM r1 
		EXCEPT 
			(SELECT * FROM r2);
	/*b*/
		SELECT * INTO r3b 
		FROM r1 
		WHERE EXISTS 
			(SELECT * FROM r2 WHERE r1.A=r2.A AND r1.B=r2.B);

-- zadanie 4
	CREATE TABLE grupa(
	Numer int primary key,
	LiczbaUczestnikow int
	);

	CREATE TABLE obiekt(
	Nazwa varchar(100)
	);

	CREATE TABLE zwiedzila(
	Numerg int,
	Nazwao varchar(100)
	);

	INSERT INTO grupa VALUES (1,15),(2,19), (3,17),(4,19);
	INSERT INTO obiekt VALUES ('Muzeum'),('ZOO'),('Zamek');
	INSERT INTO zwiedzila VALUES (1,'Muzeum'), (2,'ZOO'), (3,'Zamek');

--WYNIKI

--zadanie 1 
		select * from r3
--zadanie 2
		select * from r2a
		select * from r2b
		select * from r2c
--zadanie 3 
		select * from r3a
		select * from r3b
-- zadanie 4		
		select * from grupa
		select * from obiekt 
		select * from zwiedzila
		SELECT Grupa.Numer,Obiekt.Nazwa 
		FROM Grupa,Obiekt 
		EXCEPT 
			(SELECT * FROM Zwiedzila) 


