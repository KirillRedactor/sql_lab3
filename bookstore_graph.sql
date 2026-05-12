-- ============================================================
-- Графовая база данных: Книжный магазин
-- Вариант 42: Покупатели, издательства, серии
-- MS SQL Server Graph Tables
-- ============================================================

USE master;
GO

IF DB_ID('BookstoreGraphDB') IS NOT NULL
    DROP DATABASE BookstoreGraphDB;
GO

CREATE DATABASE BookstoreGraphDB;
GO

USE BookstoreGraphDB;
GO

-- ============================================================
-- РАЗДЕЛ 1: СОЗДАНИЕ ТАБЛИЦ УЗЛОВ (NODE TABLES)
-- ============================================================

-- 1.1 Таблица узлов: Покупатели
CREATE TABLE Buyers (
    BuyerID       INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100) NOT NULL,
    Email         NVARCHAR(100) NOT NULL,
    Phone         NVARCHAR(20)  NOT NULL,
    City          NVARCHAR(100) NOT NULL,
    BirthDate     DATE          NOT NULL,
    LoyaltyLevel  NVARCHAR(50)  NOT NULL  -- Стандарт / Серебро / Золото / Платина
) AS NODE;
GO

-- 1.2 Таблица узлов: Издательства
CREATE TABLE Publishers (
    PublisherID   INT IDENTITY(1,1) PRIMARY KEY,
    Name          NVARCHAR(150) NOT NULL,
    Country       NVARCHAR(100) NOT NULL,
    City          NVARCHAR(100) NOT NULL,
    Founded       INT           NOT NULL,  -- год основания
    Website       NVARCHAR(200) NULL,
    Specialization NVARCHAR(150) NOT NULL  -- жанровая специализация
) AS NODE;
GO

-- 1.3 Таблица узлов: Серии книг
CREATE TABLE Series (
    SeriesID      INT IDENTITY(1,1) PRIMARY KEY,
    SeriesName    NVARCHAR(150) NOT NULL,
    Genre         NVARCHAR(100) NOT NULL,
    BooksCount    INT           NOT NULL,  -- кол-во книг в серии
    IsCompleted   BIT           NOT NULL,  -- завершена ли серия
    AgeRating     NVARCHAR(10)  NOT NULL   -- 0+, 6+, 12+, 16+, 18+
) AS NODE;
GO

-- 1.4 Таблица узлов: Книги
CREATE TABLE Books (
    BookID        INT IDENTITY(1,1) PRIMARY KEY,
    Title         NVARCHAR(200) NOT NULL,
    Author        NVARCHAR(150) NOT NULL,
    ISBN          NVARCHAR(20)  NOT NULL,
    PublishYear   INT           NOT NULL,
    Pages         INT           NOT NULL,
    Price         DECIMAL(8,2)  NOT NULL,
    Genre         NVARCHAR(100) NOT NULL,
    InStock       INT           NOT NULL   -- остаток на складе
) AS NODE;
GO

-- ============================================================
-- РАЗДЕЛ 2: ЗАПОЛНЕНИЕ ТАБЛИЦ УЗЛОВ
-- ============================================================

-- 2.1 Покупатели (10 записей)
INSERT INTO Buyers (FullName, Email, Phone, City, BirthDate, LoyaltyLevel) VALUES
(N'Соколов Артём Игоревич',       N'sokolov@mail.ru',     N'+7-916-123-4567', N'Москва',           '1990-05-14', N'Золото'),
(N'Кузнецова Мария Дмитриевна',   N'kuznetsova@gmail.com',N'+7-911-234-5678', N'Санкт-Петербург',  '1995-08-22', N'Платина'),
(N'Попов Денис Александрович',    N'popov@yandex.ru',     N'+7-903-345-6789', N'Казань',           '1988-12-03', N'Серебро'),
(N'Лебедева Анна Сергеевна',      N'lebedeva@inbox.ru',   N'+7-922-456-7890', N'Новосибирск',      '1993-03-17', N'Золото'),
(N'Козлов Виктор Павлович',       N'kozlov@rambler.ru',   N'+7-905-567-8901', N'Екатеринбург',     '1985-07-29', N'Стандарт'),
(N'Морозова Елена Николаевна',     N'morozova@mail.ru',    N'+7-919-678-9012', N'Краснодар',        '1997-01-11', N'Серебро'),
(N'Васильев Алексей Юрьевич',     N'vasiliev@gmail.com',  N'+7-926-789-0123', N'Москва',           '1982-09-05', N'Платина'),
(N'Новикова Ольга Романовна',      N'novikova@yandex.ru',  N'+7-931-890-1234', N'Ростов-на-Дону',   '1991-06-18', N'Золото'),
(N'Фёдоров Кирилл Борисович',     N'fedorov@inbox.ru',    N'+7-908-901-2345', N'Пермь',            '1987-11-25', N'Стандарт'),
(N'Степанова Юлия Владимировна',  N'stepanova@mail.ru',   N'+7-917-012-3456', N'Нижний Новгород',  '1999-04-07', N'Серебро');
GO

-- 2.2 Издательства (10 записей)
INSERT INTO Publishers (Name, Country, City, Founded, Website, Specialization) VALUES
(N'Эксмо',             N'Россия',       N'Москва',          1991, N'www.eksmo.ru',          N'Художественная литература, нон-фикшн'),
(N'АСТ',               N'Россия',       N'Москва',          1990, N'www.ast.ru',            N'Широкий профиль'),
(N'Питер',             N'Россия',       N'Санкт-Петербург', 1991, N'www.piter.com',         N'IT, бизнес, психология'),
(N'МИФ',               N'Россия',       N'Москва',          2005, N'www.mann-ivanov-ferber.ru', N'Бизнес, саморазвитие'),
(N'Альпина Паблишер',  N'Россия',       N'Москва',          1998, N'www.alpina.ru',         N'Бизнес, наука, нон-фикшн'),
(N'Penguin Books',     N'Великобритания',N'Лондон',         1935, N'www.penguin.co.uk',     N'Художественная литература'),
(N'O\'Reilly Media',   N'США',          N'Севастополь (CA)',1978, N'www.oreilly.com',       N'IT, технологии'),
(N'Росмэн',            N'Россия',       N'Москва',          1992, N'www.rosman.ru',         N'Детская литература'),
(N'Азбука',            N'Россия',       N'Санкт-Петербург', 1995, N'www.azbooka.ru',        N'Классика, современная проза'),
(N'Bloomsbury',        N'Великобритания',N'Лондон',         1986, N'www.bloomsbury.com',    N'Художественная и детская литература');
GO

-- 2.3 Серии книг (10 записей)
INSERT INTO Series (SeriesName, Genre, BooksCount, IsCompleted, AgeRating) VALUES
(N'Ведьмак',                   N'Фэнтези',            8,  1, N'16+'),
(N'Гарри Поттер',              N'Детское фэнтези',    7,  1, N'6+'),
(N'Метро 2033',                N'Постапокалипсис',    35, 0, N'18+'),
(N'Сапиенс и человек',         N'Нон-фикшн',          3,  1, N'16+'),
(N'Программирование на Python',N'IT / Учебная',       5,  0, N'12+'),
(N'Три тела',                  N'Научная фантастика', 3,  1, N'16+'),
(N'Джек Ричер',                N'Триллер',            27, 0, N'18+'),
(N'Дюна',                      N'Научная фантастика', 6,  1, N'12+'),
(N'Академия',                  N'Научная фантастика', 7,  1, N'12+'),
(N'Щегол и другие',            N'Современная проза',  4,  1, N'18+');
GO

-- 2.4 Книги (10 записей)
INSERT INTO Books (Title, Author, ISBN, PublishYear, Pages, Price, Genre, InStock) VALUES
(N'Последнее желание',              N'Анджей Сапковский',   N'978-5-17-090765-1', 1993, 288,  599.00,  N'Фэнтези',              45),
(N'Гарри Поттер и философский камень', N'Дж.К. Роулинг',   N'978-5-389-07435-4', 1997, 432,  749.00,  N'Детское фэнтези',      120),
(N'Метро 2033',                     N'Дмитрий Глуховский',  N'978-5-17-024462-5', 2002, 384,  499.00,  N'Постапокалипсис',      60),
(N'Sapiens: Краткая история человечества', N'Юваль Ной Харари', N'978-5-17-084978-2', 2011, 512, 899.00, N'Нон-фикшн',           80),
(N'Изучаем Python',                 N'Марк Лутц',           N'978-5-4461-0826-4', 2019, 1280, 1499.00, N'IT / Учебная',         30),
(N'Задача трёх тел',                N'Лю Цысинь',           N'978-5-17-103536-2', 2008, 400,  799.00,  N'Научная фантастика',   55),
(N'Убить пересмешника',             N'Харпер Ли',           N'978-5-389-12347-1', 1960, 352,  549.00,  N'Классика',             40),
(N'Дюна',                          N'Фрэнк Герберт',       N'978-5-17-099720-1', 1965, 688,  849.00,  N'Научная фантастика',   35),
(N'Основание',                     N'Айзек Азимов',        N'978-5-17-104451-7', 1951, 320,  649.00,  N'Научная фантастика',   50),
(N'Щегол',                         N'Донна Тартт',         N'978-5-86-471724-6', 2013, 827,  799.00,  N'Современная проза',    25);
GO

-- ============================================================
-- РАЗДЕЛ 3: СОЗДАНИЕ ТАБЛИЦ РЁБЕР (EDGE TABLES)
-- ============================================================

-- 3.1 Покупатель покупает книгу (Buyer -> Book)
CREATE TABLE Purchases (
    PurchaseDate  DATE          NOT NULL,
    Quantity      INT           NOT NULL DEFAULT 1,
    TotalPrice    DECIMAL(10,2) NOT NULL,
    PaymentMethod NVARCHAR(50)  NOT NULL,  -- наличные / карта / онлайн
    Rating        TINYINT       NULL        -- оценка покупателя 1-5
) AS EDGE,
    CONSTRAINT EC_Purchases CONNECTION (Buyers TO Books);
GO

-- 3.2 Издательство выпускает книгу (Publisher -> Book)
CREATE TABLE Publishes (
    ContractDate  DATE          NOT NULL,
    Edition       INT           NOT NULL DEFAULT 1,  -- номер издания
    PrintRun      INT           NOT NULL,            -- тираж
    RoyaltyRate   DECIMAL(4,2)  NOT NULL             -- роялти автору (%)
) AS EDGE,
    CONSTRAINT EC_Publishes CONNECTION (Publishers TO Books);
GO

-- 3.3 Книга входит в серию (Book -> Series)
CREATE TABLE BelongsTo (
    VolumeNumber  INT           NOT NULL,  -- номер тома в серии
    AddedDate     DATE          NOT NULL
) AS EDGE,
    CONSTRAINT EC_BelongsTo CONNECTION (Books TO Series);
GO

-- 3.4 Покупатель подписан на серию (Buyer -> Series)
CREATE TABLE Subscribes (
    SubscribeDate DATE          NOT NULL,
    Notifications BIT           NOT NULL DEFAULT 1,  -- уведомления о новинках
    Status        NVARCHAR(50)  NOT NULL             -- активна / приостановлена
) AS EDGE,
    CONSTRAINT EC_Subscribes CONNECTION (Buyers TO Series);
GO

-- 3.5 Покупатель рекомендует книгу другому покупателю (Buyer -> Buyer)
CREATE TABLE Recommends (
    RecommendDate DATE          NOT NULL,
    BookID        INT           NOT NULL,  -- какую книгу рекомендует
    Comment       NVARCHAR(300) NULL
) AS EDGE,
    CONSTRAINT EC_Recommends CONNECTION (Buyers TO Buyers);
GO

-- ============================================================
-- РАЗДЕЛ 4: ЗАПОЛНЕНИЕ ТАБЛИЦ РЁБЕР
-- ============================================================

-- 4.1 Покупки (Purchases: Buyer -> Book)
INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-01-15', 1, 599.00, N'Карта', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 1 AND Bk.BookID = 1;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-02-03', 2, 1498.00, N'Онлайн', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 2 AND Bk.BookID = 2;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-02-18', 1, 499.00, N'Наличные', 4
FROM Buyers B, Books Bk WHERE B.BuyerID = 3 AND Bk.BookID = 3;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-03-07', 1, 899.00, N'Карта', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 4 AND Bk.BookID = 4;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-03-22', 1, 1499.00, N'Онлайн', 4
FROM Buyers B, Books Bk WHERE B.BuyerID = 5 AND Bk.BookID = 5;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-04-10', 1, 799.00, N'Карта', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 6 AND Bk.BookID = 6;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-04-25', 1, 549.00, N'Онлайн', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 7 AND Bk.BookID = 7;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-05-03', 1, 849.00, N'Карта', 4
FROM Buyers B, Books Bk WHERE B.BuyerID = 8 AND Bk.BookID = 8;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-05-19', 2, 1298.00, N'Наличные', 4
FROM Buyers B, Books Bk WHERE B.BuyerID = 9 AND Bk.BookID = 9;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-06-01', 1, 799.00, N'Карта', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 10 AND Bk.BookID = 10;

-- Дополнительные покупки (один покупатель — несколько книг)
INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-06-15', 1, 749.00, N'Онлайн', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 1 AND Bk.BookID = 2;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-07-02', 1, 799.00, N'Карта', 4
FROM Buyers B, Books Bk WHERE B.BuyerID = 2 AND Bk.BookID = 6;

INSERT INTO Purchases ($from_id, $to_id, PurchaseDate, Quantity, TotalPrice, PaymentMethod, Rating)
SELECT B.$node_id, Bk.$node_id, '2024-07-20', 1, 649.00, N'Карта', 5
FROM Buyers B, Books Bk WHERE B.BuyerID = 7 AND Bk.BookID = 9;
GO

-- 4.2 Издательство выпускает книгу (Publishes: Publisher -> Book)
-- Эксмо -> Ведьмак
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2015-03-01', 3, 50000, 8.00
FROM Publishers P, Books B WHERE P.PublisherID = 1 AND B.BookID = 1;

-- Росмэн -> Гарри Поттер
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2014-09-01', 5, 100000, 10.00
FROM Publishers P, Books B WHERE P.PublisherID = 8 AND B.BookID = 2;

-- АСТ -> Метро 2033
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2010-01-15', 2, 75000, 9.00
FROM Publishers P, Books B WHERE P.PublisherID = 2 AND B.BookID = 3;

-- Эксмо -> Sapiens
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2016-06-01', 4, 60000, 7.50
FROM Publishers P, Books B WHERE P.PublisherID = 1 AND B.BookID = 4;

-- Питер -> Изучаем Python
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2019-02-01', 1, 20000, 12.00
FROM Publishers P, Books B WHERE P.PublisherID = 3 AND B.BookID = 5;

-- Эксмо -> Задача трёх тел
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2017-11-01', 2, 40000, 8.50
FROM Publishers P, Books B WHERE P.PublisherID = 1 AND B.BookID = 6;

-- Penguin -> Убить пересмешника
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2002-01-01', 8, 30000, 6.00
FROM Publishers P, Books B WHERE P.PublisherID = 6 AND B.BookID = 7;

-- АСТ -> Дюна
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2018-05-01', 3, 35000, 7.00
FROM Publishers P, Books B WHERE P.PublisherID = 2 AND B.BookID = 8;

-- Азбука -> Основание
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2020-03-01', 2, 25000, 6.50
FROM Publishers P, Books B WHERE P.PublisherID = 9 AND B.BookID = 9;

-- Bloomsbury -> Щегол
INSERT INTO Publishes ($from_id, $to_id, ContractDate, Edition, PrintRun, RoyaltyRate)
SELECT P.$node_id, B.$node_id, '2014-07-01', 2, 45000, 9.50
FROM Publishers P, Books B WHERE P.PublisherID = 10 AND B.BookID = 10;
GO

-- 4.3 Книга входит в серию (BelongsTo: Book -> Series)
INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2015-01-01'
FROM Books B, Series S WHERE B.BookID = 1 AND S.SeriesID = 1;  -- Ведьмак

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2014-09-01'
FROM Books B, Series S WHERE B.BookID = 2 AND S.SeriesID = 2;  -- Гарри Поттер

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2010-01-01'
FROM Books B, Series S WHERE B.BookID = 3 AND S.SeriesID = 3;  -- Метро 2033

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2016-06-01'
FROM Books B, Series S WHERE B.BookID = 4 AND S.SeriesID = 4;  -- Сапиенс

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2019-02-01'
FROM Books B, Series S WHERE B.BookID = 5 AND S.SeriesID = 5;  -- Python

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2017-11-01'
FROM Books B, Series S WHERE B.BookID = 6 AND S.SeriesID = 6;  -- Три тела

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2018-05-01'
FROM Books B, Series S WHERE B.BookID = 8 AND S.SeriesID = 8;  -- Дюна

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2020-03-01'
FROM Books B, Series S WHERE B.BookID = 9 AND S.SeriesID = 9;  -- Академия

INSERT INTO BelongsTo ($from_id, $to_id, VolumeNumber, AddedDate)
SELECT B.$node_id, S.$node_id, 1, '2014-07-01'
FROM Books B, Series S WHERE B.BookID = 10 AND S.SeriesID = 10; -- Щегол
GO

-- 4.4 Покупатель подписан на серию (Subscribes: Buyer -> Series)
INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-06-01', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 1 AND S.SeriesID = 1;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-01-15', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 2 AND S.SeriesID = 2;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2022-11-20', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 3 AND S.SeriesID = 3;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-07-10', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 4 AND S.SeriesID = 4;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-09-05', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 5 AND S.SeriesID = 5;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-03-22', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 6 AND S.SeriesID = 6;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2022-08-14', 0, N'Приостановлена'
FROM Buyers B, Series S WHERE B.BuyerID = 7 AND S.SeriesID = 8;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-05-30', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 8 AND S.SeriesID = 8;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2024-01-12', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 9 AND S.SeriesID = 9;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-10-08', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 10 AND S.SeriesID = 10;

-- Дополнительные подписки
INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2024-02-01', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 1 AND S.SeriesID = 6;

INSERT INTO Subscribes ($from_id, $to_id, SubscribeDate, Notifications, Status)
SELECT B.$node_id, S.$node_id, '2023-12-01', 1, N'Активна'
FROM Buyers B, Series S WHERE B.BuyerID = 2 AND S.SeriesID = 8;
GO

-- 4.5 Покупатель рекомендует книгу покупателю (Recommends: Buyer -> Buyer)
INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-02-20', 1, N'Отличная фэнтези-сага, советую начать с первого тома!'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 1 AND B2.BuyerID = 3;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-03-05', 2, N'Классика для всей семьи, покупай сразу всю серию'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 2 AND B2.BuyerID = 6;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-04-12', 6, N'Лучшая научная фантастика последних лет'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 6 AND B2.BuyerID = 1;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-04-28', 5, N'Must-have для любого программиста'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 5 AND B2.BuyerID = 9;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-05-15', 8, N'Дюна — эпос на все времена!'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 8 AND B2.BuyerID = 4;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-06-10', 4, N'Обязательно для общего развития'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 4 AND B2.BuyerID = 10;

INSERT INTO Recommends ($from_id, $to_id, RecommendDate, BookID, Comment)
SELECT B1.$node_id, B2.$node_id, '2024-06-25', 9, N'Азимов — классика sci-fi, не пожалеешь'
FROM Buyers B1, Buyers B2 WHERE B1.BuyerID = 7 AND B2.BuyerID = 2;
GO

-- ============================================================
-- РАЗДЕЛ 5: ЗАПРОСЫ С ИСПОЛЬЗОВАНИЕМ ФУНКЦИИ MATCH
-- ============================================================

-- ---------------------------------------------------------------
-- Запрос 1: Покупатель -> Книга <- Издательство
-- Найти всех покупателей, купивших книги конкретного издательства (Эксмо),
-- с оценкой 5, и показать какие именно книги они купили
-- ---------------------------------------------------------------
SELECT
    B.FullName          AS Покупатель,
    B.City              AS Город,
    B.LoyaltyLevel      AS УровеньЛояльности,
    Bk.Title            AS Книга,
    Bk.Author           AS Автор,
    P.Name              AS Издательство,
    Pur.PurchaseDate    AS ДатаПокупки,
    Pur.TotalPrice      AS СуммаПокупки,
    Pur.Rating          AS ОценкаПокупателя
FROM
    Buyers      AS B,
    Purchases   AS Pur,
    Books       AS Bk,
    Publishes   AS Pub,
    Publishers  AS P
WHERE
    MATCH(B-(Pur)->Bk AND P-(Pub)->Bk)
    AND Pur.Rating = 5
    AND P.Name = N'Эксмо'
ORDER BY
    Pur.PurchaseDate;
GO

-- ---------------------------------------------------------------
-- Запрос 2: Покупатель -> Серия <- Книга <- Издательство
-- Найти издательства, книги которых входят в серии,
-- на которые подписаны покупатели с уровнем «Платина»
-- ---------------------------------------------------------------
SELECT
    B.FullName          AS ПлатиновыйПокупатель,
    S.SeriesName        AS Серия,
    S.Genre             AS ЖанрСерии,
    Sub.SubscribeDate   AS ДатаПодписки,
    Bk.Title            AS Книга,
    P.Name              AS Издательство,
    P.Specialization    AS СпециализацияИздательства
FROM
    Buyers      AS B,
    Subscribes  AS Sub,
    Series      AS S,
    BelongsTo   AS BT,
    Books       AS Bk,
    Publishes   AS Pub,
    Publishers  AS P
WHERE
    MATCH(B-(Sub)->S AND Bk-(BT)->S AND P-(Pub)->Bk)
    AND B.LoyaltyLevel = N'Платина'
ORDER BY
    B.FullName, S.SeriesName;
GO

-- ---------------------------------------------------------------
-- Запрос 3: Покупатель A -> Покупатель B -> Книга
-- Найти цепочки: покупатель получил рекомендацию
-- и в итоге купил рекомендованную книгу
-- ---------------------------------------------------------------
SELECT
    B1.FullName         AS Рекомендатель,
    Rec.RecommendDate   AS ДатаРекомендации,
    Rec.Comment         AS Комментарий,
    B2.FullName         AS Получатель,
    Bk.Title            AS РекомендованнаяКнига,
    Bk.Author           AS Автор,
    Bk.Price            AS ЦенаКниги,
    Pur.PurchaseDate    AS ДатаПокупки,
    Pur.Rating          AS ОценкаПослеПокупки
FROM
    Buyers      AS B1,
    Recommends  AS Rec,
    Buyers      AS B2,
    Purchases   AS Pur,
    Books       AS Bk
WHERE
    MATCH(B1-(Rec)->B2-(Pur)->Bk)
    AND Rec.BookID = Bk.BookID
ORDER BY
    Rec.RecommendDate;
GO

-- ---------------------------------------------------------------
-- Запрос 4: Издательство -> Книга -> Серия <- Покупатель
-- Найти покупателей, подписанных на серии,
-- в которые входят книги российских издательств
-- ---------------------------------------------------------------
SELECT
    P.Name              AS Издательство,
    P.Country           AS СтранаИздательства,
    Bk.Title            AS Книга,
    S.SeriesName        AS Серия,
    S.Genre             AS ЖанрСерии,
    B.FullName          AS Подписчик,
    B.City              AS ГородПодписчика,
    Sub.SubscribeDate   AS ДатаПодписки,
    Sub.Status          AS СтатусПодписки
FROM
    Publishers  AS P,
    Publishes   AS Pub,
    Books       AS Bk,
    BelongsTo   AS BT,
    Series      AS S,
    Subscribes  AS Sub,
    Buyers      AS B
WHERE
    MATCH(P-(Pub)->Bk-(BT)->S AND B-(Sub)->S)
    AND P.Country = N'Россия'
ORDER BY
    P.Name, S.SeriesName;
GO

-- ---------------------------------------------------------------
-- Запрос 5: Трёхзвенная цепочка покупателей через рекомендации
-- с выходом на серию — кто кому рекомендовал книгу из серии
-- B1 -> B2 -> Книга -> Серия
-- ---------------------------------------------------------------
SELECT
    B1.FullName         AS ПервыйРекомендатель,
    B1.LoyaltyLevel     AS ЛояльностьРекомендателя,
    B2.FullName         AS ПолучательРекомендации,
    Bk.Title            AS Книга,
    Bk.Author           AS Автор,
    Bk.Price            AS Цена,
    S.SeriesName        AS Серия,
    S.Genre             AS Жанр,
    BT.VolumeNumber     AS НомерТомаВСерии
FROM
    Buyers      AS B1,
    Recommends  AS Rec,
    Buyers      AS B2,
    Purchases   AS Pur,
    Books       AS Bk,
    BelongsTo   AS BT,
    Series      AS S
WHERE
    MATCH(B1-(Rec)->B2-(Pur)->Bk-(BT)->S)
ORDER BY
    B1.FullName, S.SeriesName;
GO

-- ============================================================
-- РАЗДЕЛ 6: ЗАПРОСЫ С ИСПОЛЬЗОВАНИЕМ SHORTEST_PATH
-- ============================================================

-- ---------------------------------------------------------------
-- Запрос SHORTEST_PATH №1: Шаблон "+"
-- Найти кратчайший путь распространения рекомендаций
-- между покупателями (цепочка любой длины).
-- Вывести всех промежуточных покупателей и длину пути.
-- ---------------------------------------------------------------
SELECT
    Anchor.FullName                             AS НачальныйПокупатель,
    Anchor.City                                 AS ГородНачального,
    STRING_AGG(Via.FullName, ' → ')
        WITHIN GROUP (GRAPH PATH)               AS ЦепочкаРекомендаций,
    LAST_VALUE(Via.FullName)
        WITHIN GROUP (GRAPH PATH)               AS КонечныйПокупатель,
    COUNT(Rec.RecommendDate)
        WITHIN GROUP (GRAPH PATH)               AS ДлинаПути
FROM
    Buyers      AS Anchor,
    Recommends  FOR PATH AS Rec,
    Buyers      FOR PATH AS Via
WHERE
    MATCH(SHORTEST_PATH(Anchor(-(Rec)->Via)+))
ORDER BY
    ДлинаПути,
    Anchor.FullName;
GO

-- ---------------------------------------------------------------
-- Запрос SHORTEST_PATH №2: Шаблон "{1,3}"
-- Найти кратчайшие пути от конкретного покупателя
-- (Соколов, BuyerID=1) до других через 1-3 шага рекомендаций.
-- Вывести цепочку имён и какие книги рекомендовали на каждом шаге.
-- ---------------------------------------------------------------
SELECT
    Anchor.FullName                             AS НачальныйПокупатель,
    STRING_AGG(Via.FullName, ' → ')
        WITHIN GROUP (GRAPH PATH)               AS ПромежуточныеПокупатели,
    LAST_VALUE(Via.FullName)
        WITHIN GROUP (GRAPH PATH)               AS КонечныйПокупатель,
    STRING_AGG(CAST(Rec.BookID AS NVARCHAR(10)), ' → ')
        WITHIN GROUP (GRAPH PATH)               AS КнигиВЦепочке,
    COUNT(Rec.RecommendDate)
        WITHIN GROUP (GRAPH PATH)               AS КоличествоШагов
FROM
    Buyers      AS Anchor,
    Recommends  FOR PATH AS Rec,
    Buyers      FOR PATH AS Via
WHERE
    MATCH(SHORTEST_PATH(Anchor(-(Rec)->Via){1,3}))
    AND Anchor.BuyerID = 1
ORDER BY
    КоличествоШагов,
    КонечныйПокупатель;
GO

-- ============================================================
-- ДОПОЛНИТЕЛЬНЫЕ ПРОВЕРОЧНЫЕ ЗАПРОСЫ
-- ============================================================

-- Статистика покупок по уровням лояльности
SELECT
    B.LoyaltyLevel          AS УровеньЛояльности,
    COUNT(*)                AS КоличествоПокупок,
    SUM(Pur.TotalPrice)     AS ОбщаяСумма,
    AVG(Pur.Rating)         AS СредняяОценка
FROM Buyers B, Purchases Pur, Books Bk
WHERE MATCH(B-(Pur)->Bk)
GROUP BY B.LoyaltyLevel
ORDER BY ОбщаяСумма DESC;

-- Самые популярные серии по подпискам
SELECT
    S.SeriesName            AS Серия,
    S.Genre                 AS Жанр,
    COUNT(*)                AS КоличествоПодписчиков
FROM Series S, Subscribes Sub, Buyers B
WHERE MATCH(B-(Sub)->S)
  AND Sub.Status = N'Активна'
GROUP BY S.SeriesName, S.Genre
ORDER BY КоличествоПодписчиков DESC;
GO
