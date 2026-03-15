drop table egzaminy
drop table studenci
drop table przedmioty

create table studenci
(
numer smallint primary key,
nazwisko varchar(30) not null

)
create table przedmioty 
(
kod int primary key,
nazwa varchar(25) not null
)
create table egzaminy
(
nrstudenta smallint references studenci(numer),
kodprzedmiotu int references przedmioty(kod),
dat datetime not null,
ocena smallint,
primary key(nrstudenta, kodprzedmiotu,dat)
)
/*zapisywanie danych do tabelki*/
insert into studenci (numer, nazwisko) values (3,'kowalski')
insert into studenci (numer, nazwisko) values (2,'nowak')
insert into studenci (numer, nazwisko) values (1,'kowalska')
alter table studenci add kod_pocztowy char(5)
insert into studenci values (4,'naz1','34445')
insert into przedmioty (kod,nazwa) values (1,'fizyka')
insert into przedmioty (kod,nazwa) values (2,'niemiecki')
insert into przedmioty (kod,nazwa) values (3,'matematyka')
insert into przedmioty (kod,nazwa) values (4,'polski')

/*zapisywanie b³êdnych danych do tabelki zad 4 1)2)*/
/*insert into egzaminy (nrstudenta, ocena) values (5,4)*/
/*insert into egzaminy (nrstudenta, kodprzedmiotu) values (5,7)*/

/*delete*/
delete from studenci where numer=4
delete from przedmioty where kod =4



/*check*/
alter table studenci 
add constraint numer_sprawdzenie check (numer>0)
alter table studenci
add constraint numer_sprawdzenie_2 check (numer<15001)
alter table przedmioty
add constraint kod_sprawdzenie check (len(kod)>0)


