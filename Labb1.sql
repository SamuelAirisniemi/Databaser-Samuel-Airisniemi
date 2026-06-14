--MoonMissions
select
	Spacecraft,
	[Launch date],
	[Carrier rocket],
	Operator,
	[Mission type]
into SuccessfulMissions
from MoonMissions
where Outcome = 'Successful';

go

update SuccessfulMissions
set [Operator] = ltrim([Operator]);

go

update SuccessfulMissions
set Spacecraft = ltrim(left(Spacecraft, charindex('(', Spacecraft + '()') -1));

go

select 
	Operator,
	[Mission type],
	count(*) as TotalMissions

from SuccessfulMissions

group by 
	Operator, 
	[Mission type]
having count(*) > 1
order by 
	Operator,
	[Mission type];

go

--Users (Fix efter kommentar)
select 
	ID,
	UserName,
	Password,
	Email,
	Phone,
	cast(concat(FirstName, ' ', Lastname) as varchar(50)) as Name,
	case
		when cast(substring(ID, 10, 1) as int) % 2 = 0 then 'Female'
		else 'Male'
	end as Gender
into NewUsers
from Users;

go

select 
	UserName,
	count(*) as DuplicateCount
from NewUsers
group by Username
having count(*) > 1;

go

with UserDuplicates as (
	select 
		ID,
		UserName,
		ROW_NUMBER() over (partition by UserName order by ID) as RowNum
	from NewUsers
)

update n
set UserName = left(d.UserName, 48) + cast(d.RowNum as varchar(2)) 
from NewUsers n
join UserDuplicates d
    on n.ID = d.ID
where d.RowNum > 1;

go

delete from NewUsers
where Gender = 'Female'
and cast(left(ID, 2) as int) < 70;

go

insert into NewUsers (
	ID,
	UserName,
	Password,
	Email,
	Phone,
	Name,
	Gender
)

values (
	'920611-4821',
	'samair',
	'mtgärcoolt123',
	'samuel.airisniemi@email.com',
	'0761234567',
	'Samuel Airisniemi',
	'Male'
);

go

select
	case
		when substring(right(ID, 2), 1, 1) % 2 = 0 then 'Female'
		else 'Male'
	end as 'Gender',
	cast(avg(floor(datediff(day, convert(date, left(ID, 6)), getdate()) / 365.25)) as int) as 'Average Age'
from NewUsers
group by
	case
		when substring(right(ID, 2), 1, 1) % 2 = 0 then 'Female'
		else 'Male'
	end;

go


--Company(joins)
select 
	p.id as Id,
	p.ProductName as Product,
	s.CompanyName as Supplier,
	c.CategoryName as Category

from company.products p
join company.suppliers s on p.SupplierId = s.Id
join company.categories c on p.CategoryId = c.Id;

go

select 
    r.RegionDescription as Region,
    count(distinct et.EmployeeId) as [Antal Anställda]
from 
    company.territories t
inner join 
    company.regions r ON t.RegionId = r.Id
inner join 
    company.employee_territory et on t.Id = et.TerritoryId
group by 
    r.RegionDescription
order by
    r.RegionDescription;

go

--Här är andra fixen efter kommentar
select
    e.Id as [Id],
    concat(e.TitleOfCourtesy, ' ', e.FirstName, ' ', e.LastName) as [Name],
    case
        when e.ReportsTo is null then 'Nobody!'
        else concat(m.TitleOfCourtesy, ' ', m.FirstName, ' ', m.LastName)
    end as [Reports to]
from
    company.employees e
left join
    company.employees m on e.ReportsTo = m.Id
order by
    e.Id;

go

select * from SuccessfulMissions;
go
select * from NewUsers;
go