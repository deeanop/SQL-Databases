drop table studenti;
create table studenti (
   id      number generated always as identity primary key,
   nume    varchar2(100) not null,
   prenume varchar2(100),
   grupa   varchar2(10),
   medie   number(4,2)
);
insert into studenti (
   nume,
   prenume,
   grupa,
   medie
) values
   ( 'Popescu',
     'Ana',
     '1042',
     9.35 );
insert into studenti (
   nume,
   prenume,
   grupa,
   medie
) values
   ( 'Ionescu',
     'Mihai',
     '1042',
     8.70 );
insert into studenti (
   nume,
   prenume,
   grupa,
   medie
) values
   ( 'Georgescu',
     'Elena',
     '1043',
     9.90 );

commit;

select *
  from studenti
 order by medie desc;
