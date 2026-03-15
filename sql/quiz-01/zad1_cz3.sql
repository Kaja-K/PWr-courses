drop table polaczenie
drop table surowce 
drop table potrawy

create table surowce
(
numer smallint primary key,
adresdost varchar(30) not null
)
create table potrawy
(
numerp int primary key,
nazwa varchar(30)
)
create table polaczenie
(
surowiec smallint references surowce(numer),
potrawa int references potrawy(numerp)
)
insert into surowce (numer,adresdost) values (1,'mickiewicza')
insert into surowce(numer,adresdost) values (2,'wyspianskiego')
insert into potrawy(numerp,nazwa) values (2,'kebab')
insert into potrawy (numerp,nazwa) values (1,'makaronzserem')
insert into polaczenie (surowiec,potrawa) values (1,2)
insert into polaczenie (surowiec,potrawa) values (2,1)


alter table surowce
add constraint surowce_spr check (numer<50000)
