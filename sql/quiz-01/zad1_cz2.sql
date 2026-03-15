 drop table polaczenie
 drop table magazyn
 drop table material

 create table material
(
indeks int primary key,
nazwa char(10),
cena smallint not null,
miara varchar(5)
)
create table magazyn
(
numer int primary key,
adres varchar(30) not null
)
create table polaczenie
(
ilemat int not null,
materia int references material(indeks),
gdzie int references magazyn(numer)
) 

insert into magazyn (numer, adres) values (3,'mickiewicza5')

alter table magazyn
add constraint magazyn_spr check (numer<5000)
