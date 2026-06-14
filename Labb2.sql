--Författare
create table Författare(
	FörfattareID int identity(1, 1) primary key,
	Förnamn varchar(50),
	Efternamn varchar(50),
	Födelsedatum date
);


insert into Författare (Förnamn, Efternamn, Födelsedatum)
values
	('John', 'Tolkien', '1892-01-03'),
	('George', 'Martin', '1948-09-20'),
	('Frank', 'Herbert', '1920-10-08'),
	('Brandon', 'Sanderson', '1975-12-19');

--select * from Författare;

--Böcker
create table Böcker(
	ISBN13 char(13) primary key,
	Titel varchar(100),
	Språk varchar(50),
	Pris decimal(10, 2),
	Utgivningsdatum date,
	FörfattareID int,
	constraint FK_FörfattareID foreign key (FörfattareID) references Författare(FörfattareID)
	);

insert into Böcker (ISBN13, Titel, Språk, Pris, Utgivningsdatum, FörfattareID)
values
	('9780000000001', 'The Fellowship of the Ring', 'Engleska', '114.00', '1954-07-29', 1),
	('9780000000002', 'The Two Towers', 'Engleska', '114.00', '1954-11-11', 1),
	('9780000000003', 'The Return of the King', 'Engleska', '136.00', '1955-10-20', 1),
	('9780000000004', 'A Game of Thrones', 'Engleska', '97.00', '1996-08-01', 2),
	('9780000000005', 'A Clash of Kings', 'Engleska', '120.00', '1998-11-16', 2),
	('9780000000006', 'A Storm of Swords', 'Engleska', '129.00', '2000-08-08', 2),
	('9780000000007', 'A Feast for Crows', 'Engleska', '115.00', '2005-10-17', 2),
	('9780000000008', 'A Dance with Dragons', 'Engleska', '139.00', '2011-07-12', 2),
	('9780000000009', 'Dune', 'Engleska', '142.00', '1965-10-01', 3),
	('9780000000010', 'Dune Messiah', 'Engleska', '102.00', '1969-06-01', 3),
	('9780000000011', 'Children of Dune', 'Engleska', '142.00', '1976-04-07', 3),
	('9780000000012', 'God Emperor of Dune', 'Engleska', '142.00', '1981-05-06', 3),
	('9780000000013', 'Heretics of Dune', 'Engleska', '142.00', '1984-04-16', 3),
	('9780000000014', 'Elantirs', 'Engleska', '165.00', '2005-04-21', 4),
	('9780000000015', 'The Final Empire', 'Engleska', '188.00', '2006-07-17', 4),
	('9780000000016', 'Warbreaker', 'Engleska', '142.00', '2009-06-09', 4),
	('9780000000017', 'The Way of Kings', 'Engleska', '148.00', '2010-08-31', 4);

--select * from Böcker;

--Butiker	
create table Butiker(
	ButikID int identity(1, 1) primary key,
	Butiksnamn varchar (100),
	Adress varchar (100),
	Postnummer varchar (10),
	Ort varchar (50));

insert into Butiker (Butiksnamn, Adress, Postnummer, Ort)
values
	('The Shire Bookshop', 'Bag End 1', '123 45', 'The Shire'),
	('Science Fiction Bokhandeln', 'Kungsgatan 19', '411 19', 'Göteborg'),
	('The Citadel', 'Scribes Hearth 2', '543 21', 'Oldtown');

select * from Butiker;

--Lagersaldo
create table LagerSaldo(
	ButikID int,
	ISBN char(13),
	Antal int,
	constraint PK_LagerSaldo primary key (ButikID, ISBN),
	constraint FK_ButikID foreign key (ButikID) references Butiker(ButikID),
	constraint FK_ISBN foreign key (ISBN) references Böcker(ISBN13));

insert into LagerSaldo (ButikID, ISBN, Antal)
values
	(1, '9789127134311', 7),
	(1, '9789127134328', 13),
	(1, '9789127134335', 4),
	(1, '9789127134342', 9),
	(1, '9789127134359', 11),
	(1, '9789127134366', 6),
	(1, '9789127134373', 14),
	(1, '9789127134380', 5),
	(2, '9789127134311', 10),
	(2, '9789127134328', 6),
	(2, '9789127134335', 15),
	(2, '9789127134342', 7),
	(2, '9789127134359', 12),
	(2, '9789127134366', 9),
	(2, '9789127134373', 3),
	(2, '9789127134380', 8),
	(3, '9789127134311', 12),
	(3, '9789127134328', 4),
	(3, '9789127134335', 9),
	(3, '9789127134342', 6),
	(3, '9789127134359', 5),
	(3, '9789127134366', 11),
	(3, '9789127134373', 8),
	(3, '9789127134403', 10);

--select * from LagerSaldo;

create table Kunder(
	KundID int identity(1, 1) primary key,
	Förnamn varchar(50),
	Efternamn varchar(50),
	Epost varchar(100),
	Telefonnummer varchar(50),
	Adress varchar(100),
	Postnummer varchar (10),
	Ort varchar(100));

insert into Kunder (Förnamn, Efternamn, Epost, Telefonnummer, Adress, Postnummer, Ort)
values
	('Frodo', 'Baggins', 'frodo.baggins@shiremail.com', '070-4411223', '1 Bagshot Row', '12345', 'Hobbiton'),
	('Arya', 'Stark', 'arya.stark@wintermail.com', '070-9923145', '7 Wolf Lane', '44122', 'Winterfell'),
	('Kaladin', 'Stormblessed', 'kaladin@rosharwind.com', '070-5532198', '12 Windrunner Street', '55221', 'Kholinar'),
	('Samwise', 'Gamgee', 'sam.gamgee@shiremail.com', '070-7712345', '4 Sunflower Lane', '12346', 'Hobbiton'),
	('Daenerys', 'Targaryen', 'dany.targaryen@valyriafire.com', '070-8899123', '9 Dragonstone Road', '77889', 'Dragonstone'),
	('Shallan', 'Davar', 'shallan.davar@lightweave.net', '070-6612344', '3 Ivory Tower Lane', '66778', 'Jah Keved');

--select all from kunder

create table Ordrar(
	OrderID int identity(1, 1) primary key,
	KundID int,
	ButikID int,
	Orderdatum date,
	Totalbelopp decimal(10, 2),
	AntalBöcker int,
	constraint FK_KundID foreign key (KundID) references Kunder(KundID),
	constraint FK_ButikID_ordrar foreign key (ButikID) references Butiker(ButikID));

insert into Ordrar (KundID, ButikID, Orderdatum, Totalbelopp, AntalBöcker)
values
	(1, 1, '2024-12-24', 228.00, 2),
	(2, 1, '2025-04-12', 97.00, 1),
	(3, 2, '2026-02-14', 387.00, 3),
	(4, 2, '2025-09-02', 284.00, 2),
	(5, 3, '2024-12-22', 426.00, 3),
	(6, 3, '2025-03-20', 333.00, 2);

--select * from Ordrar;

create table Personal(
	PersonID int identity(1, 1) primary key,
	Förnamn varchar(50),
	Efternamn varchar(100),
	Telefonnummer varchar(50),
	Epost varchar(100),
	ButikID int,
	Roll varchar(50),
	Anställningsdatum date,
	constraint FK_ButikID_Personal foreign key (ButikID) references Butiker(butikID));

insert into Personal (Förnamn, Efternamn, Telefonnummer, Epost, ButikID, Roll, Anställningsdatum)
values
	('Gandalf', 'Grey', '070-1001001', 'gandalf.grey@middleearthbooks.com', 1, 'Store Manager', '2021-01-15'),
	('Brienne', 'Tarth', '070-2002002', 'brienne.tarth@winterfellbooks.com', 1, 'Sales Associate', '2022-04-10'),
	('Dalinar', 'Kholin', '070-3003003', 'dalinar.kholin@rosharbooks.com', 2, 'Store Manager', '2020-09-01'),
	('Shen', 'Stoneward', '070-4004004', 'shen.stoneward@rosharbooks.com', 2, 'Sales Associate', '2023-02-18'),
	('Tyrion', 'Lannister', '070-5005005', 'tyrion.lannister@casterlybooks.com', 3, 'Store Manager', '2023-06-12'),
	('Vin', 'Venture', '070-6006006', 'vin.venture@mistbornbooks.com', 3, 'Sales Associate', '2024-01-05');

--select * from Personal;

create table Försäljning(
	FörsäljningsID int identity(1, 1) primary key,
	PersonID int,
	ButikID int,
	OrderID int,
	BokID char(20),
	Försäljningsdatum date,
	Antal int,
	Totalbelopp decimal(10, 2),
    constraint FK_PersonID foreign key (PersonID) references Personal(PersonID),
    constraint FK_ButikID_Försäljning foreign key (ButikID) references Butiker(ButikID),
    constraint FK_OrderID foreign key (OrderID) references Ordrar(OrderID),
    constraint FK_BokID foreign key (BokID) references Böcker(ISBN13));

insert into Försäljning (PersonID, ButikID, OrderID, BokID, Försäljningsdatum, Antal, Totalbelopp)
values
	(1, 1, 1, '9780000000001', '2024-12-12', 1, 114.00),
	(1, 1, 1, '9780000000002', '2024-12-12', 1, 114.00),
	(2, 1, 2, '9780000000004', '2025-01-03', 1, 97.00),
	(3, 2, 3, '9780000000014', '2025-02-14', 1, 165.00),
	(3, 2, 3, '9780000000015', '2025-02-14', 1, 188.00),
	(3, 2, 3, '9780000000016', '2025-02-14', 1, 34.00),
	(4, 2, 4, '9780000000003', '2025-04-02', 1, 136.00),
	(4, 2, 4, '9780000000017', '2025-04-02', 1, 148.00),
	(5, 3, 5, '9780000000009', '2024-12-22', 1, 142.00),
	(5, 3, 5, '9780000000011', '2024-12-22', 1, 142.00),
	(5, 3, 5, '9780000000013', '2024-12-22', 1, 142.00),
	(6, 3, 6, '9780000000014', '2025-03-20', 1, 165.00),
	(6, 3, 6, '9780000000017', '2025-03-20', 1, 168.00);

--select * from Försäljning;

go

create view TitlarPerFörfattare as
select
    F.Förnamn + ' ' + F.Efternamn as Namn,
    datediff(year, F.Födelsedatum, getdate()) as Ålder,
    count(distinct B.ISBN13) as Titlar,
    sum(B.Pris * LS.Antal) as LagerVärde
from
    Författare F
left join
    Böcker B on F.FörfattareID = B.FörfattareID
left join
    LagerSaldo LS on B.ISBN13 = LS.ISBN
group by
    F.FörfattareID, F.Förnamn, F.Efternamn, F.Födelsedatum;

go

--select top 1 * from TitlarPerFörfattare;
--select * from TitlarPerFörfattare;

create procedure FlyttaBok
	@FromButikID int,
	@ToButikID int,
	@ISBN char(13),
	@Antal int = 1
as
begin
    if not exists (select * from Butiker where ButikID = @FromButikID)
        raiserror ('Butiken som skall flyttas från finns inte.', 16, 1);
    if not exists (select * from Butiker where ButikID = @ToButikID)
        raiserror ('Butiken som skall flyttas till finns inte', 16, 1);
	if not exists (select * from Böcker where ISBN13 = @ISBN)
        raiserror ('Boken som skall flyttas finns inte i systemet', 16, 1);
	if (select Antal from LagerSaldo where ButikID = @FromButikID and ISBN = @ISBN) < @Antal
	begin
		raiserror ('Det finns inte tillräckligt många exemplar av boken i butiken.', 16, 1);
	end
	else
	begin
		update LagerSaldo
        set Antal = Antal - @Antal
        where ButikID = @FromButikID AND ISBN = @ISBN;
		if exists (select * from LagerSaldo where ButikID = @ToButikID and ISBN = @ISBN)
        begin
            update LagerSaldo
            set Antal = Antal + @Antal
            where ButikID = @ToButikID AND ISBN = @ISBN;
        end
        else
        begin
			insert into LagerSaldo(ButikID, ISBN, Antal)
			values(@ToButikID, @ISBN, @Antal);
		end
	end
end;

go

--select * from Lagersaldo;

create table FörfattareBöcker (
    FörfattareID int,
    BokID char(13),
    primary key (FörfattareID, BokID),
    foreign key (FörfattareID) references Författare(FörfattareID),
    foreign key (BokID) references Böcker(ISBN13)
);

insert into FörfattareBöcker (FörfattareID, BokID)
values
    (2, '9789127134359'),
    (3, '9789127134359'),
    (4, '9789127134403'),
    (1, '9789127134403'),
    (1, '9789127134328'),
    (2, '9789127134328');

--select * from FörfattareBöcker;

select F.Förnamn, F.Efternamn, B.Titel
from Författare F
join FörfattareBöcker FB on F.FörfattareID = FB.FörfattareID
join Böcker B on FB.BokID = B.ISBN13;

select B.Titel, string_agg(F.Förnamn + ' ' + F.Efternamn, ', ') as Författare
from Böcker B
join FörfattareBöcker FB on B.ISBN13 = FB.BokID
join Författare F on FB.FörfattareID = F.FörfattareID
group by B.Titel;

go

create view TopKunder as
select top 10
    K.Förnamn,
    K.Efternamn,
    count(O.OrderID) as AntalOrdrar,
    sum(F.Totalbelopp) as Totalförsäljningsbelopp
from
    Kunder K
join Ordrar O on K.KundID = O.KundID
join Försäljning F on O.OrderID = F.OrderID
group by
    K.Förnamn,
    K.Efternamn
order by
    Totalförsäljningsbelopp desc;

go

backup database Bokhandel
to disk = N'' -- Sätt i min: C:\Programmering\IT_hogskolan\Databaser-Jenny\Labb_2\JennySkoglund.bak
with format,
    name = 'BokhandelBackup',
    description = 'Full Backup of Bokhandel';