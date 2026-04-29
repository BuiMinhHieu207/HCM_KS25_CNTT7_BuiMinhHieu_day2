CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    BookID VARCHAR(10) PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Author NVARCHAR(100),
    PublishYear INT,
    Quantity INT
);

CREATE TABLE Reader (
    ReaderID VARCHAR(10) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Borrow_Card (
    CardID VARCHAR(10) PRIMARY KEY,
    ReaderID VARCHAR(10),
    BorrowDate DATE,
    FOREIGN KEY (ReaderID) REFERENCES Reader(ReaderID)
);

CREATE TABLE Borrow_Detail (
    CardID VARCHAR(10),
    BookID VARCHAR(10),
    BookStatus NVARCHAR(100),
    PRIMARY KEY (CardID, BookID),
    FOREIGN KEY (CardID) REFERENCES Borrow_Card(CardID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);

ALTER TABLE Reader 
ADD Address NVARCHAR(255);

INSERT INTO Book (BookID, Title, Author, PublishYear, Quantity) VALUES
('B01', N'Lập trình SQL căn bản', N'Nguyễn Văn A', 2020, 10),
('B02', N'Mắt Biếc', N'Nguyễn Nhật Ánh', 2019, 15),
('B03', N'Tôi thấy hoa vàng trên cỏ xanh', N'Nguyễn Nhật Ánh', 2015, 20),
('B04', N'Tiếng gọi nơi hoang dã', N'Jack London', 2018, 12),
('B05', N'Nanh Trắng', N'Jack London', 2022, 8);

INSERT INTO Reader (ReaderID, FullName, PhoneNumber, Email, Address) VALUES
('R01', N'Trần Văn B', '0901234567', 'tranvanb@email.com', N'Hà Nội'),
('R02', N'Lê Thị C', '0912345678', NULL, N'Hải Phòng'), 
('R03', N'Phạm Văn D', '0923456789', 'phamvand@email.com', N'Đà Nẵng'),
('R04', N'Nguyễn Thị E', '0934567890', NULL, N'Cần Thơ'), 
('R05', N'Vũ Văn F', '0945678901', 'vuvanf@email.com', N'TP.HCM');

INSERT INTO Borrow_Card (CardID, ReaderID, BorrowDate) VALUES
('C001', 'R01', '2026-04-10'), 
('C002', 'R03', '2026-04-15'), 
('C003', 'R05', '2025-12-05'),
('C004', 'R01', '2026-01-20'),
('C005', 'R03', '2026-03-01');

INSERT INTO Borrow_Detail (CardID, BookID, BookStatus) VALUES
('C001', 'B01', N'Bình thường'), 
('C001', 'B02', N'Hơi cũ'),
('C002', 'B04', N'Bình thường'), 
('C003', 'B03', N'Rách bìa'),
('C004', 'B05', N'Bình thường'), 
('C005', 'B01', N'Bình thường');

UPDATE Book
SET Quantity = Quantity + 5
WHERE Author = N'Nguyễn Nhật Ánh';

DELETE FROM Reader
WHERE Email IS NULL;

SELECT * FROM Book
WHERE PublishYear BETWEEN 2015 AND 2023;

SELECT r.FullName, b.CardID
FROM Reader r
JOIN Borrow_Card b ON r.ReaderID = b.ReaderID
WHERE MONTH(b.BorrowDate) = 4 AND YEAR(b.BorrowDate) = 2026;

SELECT bk.Title
FROM Borrow_Detail bd
JOIN Book bk ON bd.BookID = bk.BookID
WHERE bd.CardID = 'C001';

SELECT DISTINCT r.FullName, r.PhoneNumber
FROM Reader r
JOIN Borrow_Card bc ON r.ReaderID = bc.ReaderID
JOIN Borrow_Detail bd ON bc.CardID = bd.CardID
JOIN Book bk ON bd.BookID = bk.BookID
WHERE bk.Title = N'Lập trình SQL căn bản';

SELECT bd.CardID, bk.Title, bd.BookStatus
FROM Borrow_Detail bd
JOIN Book bk ON bd.BookID = bk.BookID
WHERE bk.Author = N'Jack London';