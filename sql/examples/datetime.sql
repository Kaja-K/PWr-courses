/*
celem tego skryptu jest przetestowanie, który format daty jest prawid³owo interpretowany przy aktualnej konfiguracji MS SQL Server
*/

drop table daty;
Create table daty (
d datetime
);
insert into daty values ( '14-10-2021');  
--insert into daty values ( '2021-10-14'); --b³¹d  rdm!!!
insert into daty values ( '2021-10-12'); --rdm!!!  10 grudnia!
insert into daty values ('1992-06-16 00:00:00.0');

-- zamiast '-' mo¿na u¿ywaæ '/', ale to nie ma wp³ywu na interpretacjê daty 

select * from daty;