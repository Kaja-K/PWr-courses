drop table jakiemiastowkraju
drop table miasto
drop table kraj

create table kraj
(
kod int primary key not null,
nazwa varchar(30) not null,
powierzchnia int
)
create table miasto
(
kodm int primary key not null,
nazwam varchar(30) not null,
ludziewtys int,
constraint ludziewtyssprawdzenie check (ludziewtys>60)
)
create table jakiemiastowkraju
(
idkraju int references kraj(kod),
idmiasta int references miasto(kodm),
primary key (idkraju,idmiasta)
)
alter table miasto
add km int not null

insert into kraj (kod,nazwa,powierzchnia) values (1,'polska',6000)
insert into kraj (kod,nazwa,powierzchnia) values (2, 'niemcy', 12000)
insert into kraj (kod,nazwa,powierzchnia) values (3, 'ukraina', 13000)
insert into kraj (kod,nazwa,powierzchnia) values (4, 'wlochy', 7000)
insert into miasto (kodm,nazwam,ludziewtys,km) values (1, 'rzym',1700,500) 
insert into miasto (kodm,nazwam,ludziewtys,km) values (2,'kijow', 1500,677)
insert into miasto (kodm,nazwam,ludziewtys,km) values (3, 'warszawa',1000,678)
insert into miasto (kodm,nazwam,ludziewtys,km) values (4, 'berlin', 2000,1235)
insert into jakiemiastowkraju (idkraju, idmiasta) values (1,3)
insert into jakiemiastowkraju (idkraju, idmiasta) values (2,4)
insert into jakiemiastowkraju (idkraju, idmiasta) values (3,2)
insert into jakiemiastowkraju (idkraju, idmiasta) values (4,1)

select nazwa,powierzchnia
from kraj
where kod between 1 and 3

alter table kraj add constraint nazwasprawdzenie check(len(nazwa)>0)
alter table miasto add constraint nazwamsprawdzenie check(len(nazwam) between 0 and 30 )


select *
from kraj
select *
from miasto
select *
from jakiemiastowkraju