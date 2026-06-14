--a)
SELECT 
    Title,
    'S' + FORMAT(Season, '00') + 'E' + FORMAT(Episode, '00') AS Episode
FROM GameOfThrones;

--b)
update Users
set UserName = lower(
    substring(FirstName, 1, 2) +
    substring(LastName, 1, 2)
    );

select * from Users;

--c)
update Airports
set 
    Time = isnull(Time, '-'),
    ICAO = isnull(ICAO, '-'),
    DST = isnull(DST, '-');

select * from Airports;

--d)
delete from Elements
where Name in ('Erbium', 'Helium', 'Nitrogen', 'Platinum', 'Selenium')
or lower(Name) like 'd%'
or lower(Name) like 'k%'
or lower(Name) like 'm%'
or lower(Name) like 'o%'
or lower(Name) like 'u%'

select * from Elements;

--e)
create table ElementsCheck (
    Symbol varchar(10),
    Name varchar(100),
    MatchYN varchar(3)
);

insert into ElementsCheck (Symbol, Name, MatchYN)
select 
    Symbol,
    Name,
    Case
        when left(Name, len(Symbol)) = Symbol then 'Yes'
        else 'no'
    end as MatchYN
from Elements;

select * from ElementsCheck

--f)
create table Colors2 (
    Name varchar(50),
    Red int,
    Green int,
    Blue int
);

insert into Colors2 (Name, Red, Green, Blue)
select Name, Red, Green, Blue
from Colors;

select 
    Name,
    '#' +
    format(Red, 'X2') +
    format(Green, 'X2') +
    format(Blue, 'X2') as code,
    Red,
    Green,
    Blue
from Colors2;

--g)
create table Types2 (
    Integer int,
    String varchar(50)
);

insert into Types2 (Integer, String)
select Integer, String
from Types;

select
    t2.Integer,
    t.Float,
    t2.String,
    t.DateTime,
    t.Bool
from Types2 t2
join Types t
    on t2.Integer = t.integer;