create database BokhandelLabb;

go

use BokhandelLabb;

go

create table Författare (
    FörfattareID int identity(1, 1) primary key,
    Förnamn varchar(100) not null,
    Efternamn varchar(100) not null,
    Födelsedatum date not null);

insert into Författare (Förnamn, Efternamn, Födelsedatum)
values
    ('John', 'Tolkien', '1892-01-03'),
    ('George', 'Martin', '1948-09-20'),
    ('Frank', 'Herbert', '1920-10-08'),
    ('Brandon', 'Sanderson', '1975-12-19');

--select * from Författare;

create table Förlag (
    FörlagID int identity(1, 1) primary key,
    FörlagsNamn varchar(100) not null unique,
    Land varchar(100));

insert into Förlag (FörlagsNamn, Land)
values
    ('Middle Earth Publishing', 'England'),
    ('Westeros Press', 'USA'),
    ('Arrakis Books', 'USA'),
    ('Cosmere Publishing', 'USA');

--select * from Förlag;

create table Genre (
    GenreID int identity(1, 1) primary key,
    GenreNamn varchar(50) not null unique);

insert into Genre (GenreNamn)
values
    ('Fantasy'),
    ('Science Fiction'),
    ('Adventure');

--select * from Genre;

create table Böcker (
    ISBN13 char(13) primary key,
    Titel varchar(150) not null,
    Språk varchar(50) not null,
    Pris decimal(10,2) not null check (Pris > 0),
    Utgivningsdatum date,
    FörlagID int,
    GenreID int,

constraint FK_Förlag
    foreign key (FörlagID)
    references Förlag(FörlagID),

constraint FK_Genre
    foreign key (GenreID)
    references Genre(GenreID));

insert into Böcker (ISBN13, Titel, Språk, Pris, Utgivningsdatum, FörlagID, GenreID)
values
    ('9780000000001', 'The Fellowship of the Ring', 'Engelska', 114.00, '1954-07-29', 1, 1),
    ('9780000000002', 'The Two Towers', 'Engelska', 114.00, '1954-11-11', 1, 1),
    ('9780000000003', 'The Return of the King', 'Engelska', 136.00, '1955-10-20', 1, 1),
    ('9780000000004', 'A Game of Thrones', 'Engelska', 97.00, '1996-08-01', 2, 1),
    ('9780000000005', 'A Clash of Kings', 'Engelska', 120.00, '1998-11-16', 2, 1),
    ('9780000000006', 'Dune', 'Engelska', 142.00, '1965-10-01', 3, 2),
    ('9780000000007', 'Dune Messiah', 'Engelska', 102.00, '1969-06-01', 3, 2),
    ('9780000000008', 'Elantris', 'Engelska', 165.00, '2005-04-21', 4, 1),
    ('9780000000009', 'Warbreaker', 'Engelska', 142.00, '2009-06-09', 4, 1),
    ('9780000000010', 'The Way of Kings', 'Engelska', 148.00, '2010-08-31', 4, 1);

--select * from Böcker;

create table BokFörfattare (
    FörfattareID int,
    ISBN13 char(13),

primary key (FörfattareID, ISBN13),

constraint FK_BokFörfattare_Författare
    foreign key (FörfattareID)
    references Författare(FörfattareID),

constraint FK_BokFörfattare_Böcker
    foreign key (ISBN13)
    references Böcker(ISBN13));

insert into BokFörfattare (FörfattareID, ISBN13)
values
    (1, '9780000000001'),
    (1, '9780000000002'),
    (1, '9780000000003'),
    (2, '9780000000004'),
    (2, '9780000000005'),
    (3, '9780000000006'),
    (3, '9780000000007'),
    (4, '9780000000008'),
    (4, '9780000000009'),
    (4, '9780000000010');

--select * from BokFörfattare;

create table Butiker (
    ButikID int identity(1, 1) primary key,
    Butiksnamn varchar(100) not null,
    Adress varchar(200),
    Postnummer varchar(10),
    Ort varchar(100));

insert into Butiker (Butiksnamn, Adress, Postnummer, Ort)
values
    ('The Shire Bookshop', 'Bag End 1', '12345', 'The Shire'),
    ('Science Fiction Bokhandeln', 'Kungsgatan 19', '41119', 'Göteborg'),
    ('The Citadel', 'Scribes Hearth 2', '54321', 'Oldtown');

--select * from Butiker;

create table LagerSaldo (
    ButikID int,
    ISBN char(13),
    Antal int not null check (Antal >= 0),

primary key (ButikID, ISBN),

constraint FK_LagerSaldo_Butik
    foreign key (ButikID)
    references Butiker(ButikID),

constraint FK_LagerSaldo_Bok
    foreign key (ISBN)
    references Böcker(ISBN13));

insert into LagerSaldo (ButikID, ISBN, Antal)
values
    (1, '9780000000001', 7),
    (1, '9780000000002', 13),
    (1, '9780000000003', 4),
    (1, '9780000000004', 9),
    (1, '9780000000005', 11),
    (2, '9780000000006', 6),
    (2, '9780000000007', 14),
    (2, '9780000000008', 5),
    (2, '9780000000009', 10),
    (3, '9780000000010', 12),
    (3, '9780000000001', 4),
    (3, '9780000000006', 9);

--select * from LagerSaldo;

create table Kunder (
    KundID int identity(1, 1) primary key,
    Förnamn varchar(100) not null,
    Efternamn varchar(100) not null,
    Epost varchar(100) unique,
    Telefonnummer varchar(50),
    Adress varchar(100),
    Postnummer varchar(10),
    Ort varchar(100));

insert into Kunder(Förnamn, Efternamn, Epost, Telefonnummer, Adress, Postnummer, Ort)
values
    ('Frodo', 'Baggins', '[frodo@shire.com](mailto:frodo@shire.com)', '0701111111', 'Bagshot Row 1', '12345', 'Hobbiton'),
    ('Arya', 'Stark', '[arya@winterfell.com](mailto:arya@winterfell.com)', '0702222222', 'Needle Street 2', '54321', 'Winterfell'),
    ('Kaladin', 'Stormblessed', '[kaladin@roshar.com](mailto:kaladin@roshar.com)', '0703333333', 'Bridge Four', '77777', 'Kholinar');

--select * from Kunder;

create table Ordrar (
    OrderID int identity(1, 1) primary key,
    KundID int not null,
    ButikID int not null,
    Orderdatum date not null,
    Totalbelopp decimal(10, 2) check (Totalbelopp >= 0),

constraint FK_Ordrar_Kund
    foreign key (KundID)
    references Kunder(KundID),

constraint FK_Ordrar_Butik
    foreign key (ButikID)
    references Butiker(ButikID));

insert into Ordrar(KundID, ButikID, Orderdatum, Totalbelopp)
values
    (1, 1, '2025-01-10', 228.00),
    (2, 2, '2025-02-14', 142.00),
    (3, 3, '2025-03-20', 313.00);

--select * from Ordrar;

create table Personal (
    PersonID int identity(1, 1) primary key,
    Förnamn varchar(50),
    Efternamn varchar(100),
    Telefonnummer varchar(50),
    Epost varchar(100),
    ButikID int,
    Roll varchar(50),
    Anställningsdatum date,

constraint FK_Personal_Butik
    foreign key (ButikID)
    references Butiker(ButikID));

insert into Personal(Förnamn, Efternamn, Telefonnummer, Epost, ButikID, Roll, Anställningsdatum)
values
    ('Gandalf', 'Grey', '0701001001', '[gandalf@middleearth.com](mailto:gandalf@middleearth.com)', 1, 'Butikschef', '2021-01-15'),
    ('Tyrion', 'Lannister', '0702002002', '[tyrion@westeros.com](mailto:tyrion@westeros.com)', 2, 'Säljare', '2022-03-10'),
    ('Dalinar', 'Kholin', '0703003003', '[dalinar@roshar.com](mailto:dalinar@roshar.com)', 3, 'Butikschef', '2020-06-01');

--select * from Personal;

create table Försäljning (
    FörsäljningsID int identity(1, 1) primary key,
    PersonID int,
    ButikID int,
    OrderID int,
    ISBN13 char(13),
    Försäljningsdatum date,
    Antal int check (Antal > 0),
    Totalbelopp decimal(10,2),

constraint FK_Försäljning_Personal
    foreign key (PersonID)
    references Personal(PersonID),

constraint FK_Försäljning_Butik
    foreign key (ButikID)
    references Butiker(ButikID),

constraint FK_Försäljning_Order
    foreign key (OrderID)
    references Ordrar(OrderID),

constraint FK_Försäljning_Bok
    foreign key (ISBN13)
    references Böcker(ISBN13));

insert into Försäljning(PersonID, ButikID, OrderID, ISBN13, Försäljningsdatum, Antal, Totalbelopp)
values
    (1, 1, 1, '9780000000001', '2025-01-10', 2, 228.00),
    (2, 2, 2, '9780000000006', '2025-02-14', 1, 142.00),
    (3, 3, 3, '9780000000010', '2025-03-20', 1, 148.00),
    (3, 3, 3, '9780000000008', '2025-03-20', 1, 165.00);

--select * from Försäljning;
go

create view TitlarPerFörfattare as
select
    F.Förnamn + ' ' + F.Efternamn as Namn,
    datediff(year, F.Födelsedatum, getdate()) as Ålder,
    count(distinct BF.ISBN13) as Titlar,
    sum(B.Pris * LS.Antal) as LagerVärde
    from Författare F
    left join BokFörfattare BF
    on F.FörfattareID = BF.FörfattareID
    left join Böcker B
    on BF.ISBN13 = B.ISBN13
    left join LagerSaldo LS
    on B.ISBN13 = LS.ISBN
    group by
    F.FörfattareID,
    F.Förnamn,
    F.Efternamn,
    F.Födelsedatum;

go

create view FörsäljningPerButik as
select
    B.Butiksnamn,
    count(F.FörsäljningsID) as AntalFörsäljningar,
    sum(F.Totalbelopp) as TotalOmsättning
    from Butiker B
    join Försäljning F
    on B.ButikID = F.ButikID
    group by B.Butiksnamn;

go

create procedure FlyttaBok
    @FromButikID int,
    @ToButikID int,
    @ISBN char(13),
    @Antal int = 1
as
begin

begin try

    begin transaction;

    if not exists (select * from Butiker where ButikID = @FromButikID)

    begin
        raiserror ('Från-butiken finns inte.', 16, 1);
    end

    if not exists (select * from Butiker where ButikID = @ToButikID)

    begin
        raiserror ('Till-butiken finns inte.', 16, 1);
    end

    if not exists (select * from Böcker where ISBN13 = @ISBN)

    begin
        raiserror ('Boken finns inte.', 16, 1);
    end

    if (select Antal from LagerSaldo where ButikID = @FromButikID and ISBN = @ISBN) < @Antal

    begin
        raiserror ('Inte tillräckligt många böcker i lager.', 16, 1);
    end

    update LagerSaldo
    set Antal = Antal - @Antal
    where ButikID = @FromButikID
    and ISBN = @ISBN;

    if exists (select * from LagerSaldo where ButikID = @ToButikID and ISBN = @ISBN)
    begin

        update LagerSaldo
        set Antal = Antal + @Antal
        where ButikID = @ToButikID
        and ISBN = @ISBN;

    end

    else

    begin

        insert into LagerSaldo(ButikID, ISBN, Antal)
        values
            (@ToButikID, @ISBN, @Antal);

    end

    commit transaction;

end try

begin catch

    rollback transaction;

    print 'Fel uppstod vid flytt av bok.';

end catch

end;

go

select * from TitlarPerFörfattare;

select * from FörsäljningPerButik;

select
    B.Titel,
    string_agg(F.Förnamn + ' ' + F.Efternamn, ', ') as Författare
    from Böcker B
    join BokFörfattare BF
    on B.ISBN13 = BF.ISBN13
    join Författare F
    on BF.FörfattareID = F.FörfattareID
    group by B.Titel;

backup database BokhandelLabb
to disk = 'C:\Users\samue\Documents\code\Databaser-Samuel-Airisniemi\Databaser-Samuel-Airisniemi\Backup\Bokhandel.bak'
with format,
name = 'BokhandelBackup',
description = 'Backup av databasen Bokhandel';

go
