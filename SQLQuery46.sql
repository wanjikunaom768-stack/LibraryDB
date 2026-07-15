CREATE LibraryDB;
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE
);
INSERT INTO Members
VALUES
(1,'Alice','alice@mail.com'),
(2,'Bob','bob@mail.com'),
(3,'Eve','eve@mail.com'),
(4,'Cain','cain@mail.com'),
(5,'Albert','albert@mail.com');
CREATE TABLE Books (
    ISBN INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100) NOT NULL
);
INSERT INTO Books (ISBN, Title, Author)
VALUES
('123648', 'Networking', 'White Black'),
('306090', 'Distributed Systems', 'Wright Left'),
('202040', 'Internet Security', 'Cain Tech'),
('305544', 'Data Principles', 'Eve Rose');
CREATE TABLE Borrowing
(
    BorrowID VARCHAR(10) PRIMARY KEY,
    MemberID INT NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE
);
INSERT INTO Borrowing
(BorrowID, MemberID, ISBN, BorrowDate, ReturnDate)
VALUES
('B001',1,'123648','2026-05-04','2026-05-14'),
('B002',3,'305544','2026-04-29','2026-05-12'),
('B003',2,'202040','2026-05-05','2026-05-21'),
('B004',4,'306090','2026-05-07','2026-05-26');
ALTER TABLE Borrowing
ADD CONSTRAINT FK_Member
FOREIGN KEY (MemberID)
REFERENCES Members(MemberID);
ALTER TABLE Borrowing
ADD CONSTRAINT FK_Book
FOREIGN KEY (ISBN)
REFERENCES Books(ISBN);
DELETE FROM Borrowing
WHERE BorrowID = 'B004';
ALTER TABLE Members 
ADD  Password TEXT;
UPDATE Members 
SET Email = 'alice2026@mail.com'
WHERE MemberID = 1;
DELETE FROM Books
WHERE Title = 'Distributed Systems';
SELECT 
 m.Name,
 b.Title,
 br.MemberID
 br.ISBN
 FROM Borrowing br
 INNER JOIN Members m ON br.MemberID= m.MemberID
 INNER JOIN Books b ON br.ISBN = b.ISBN;
CREATE TRIGGER PreventionMembersDeletion
ON Members
AFTER DELETE 
AS
BEGIN
    RAISERROR('You cannot delete from members table.',16,1);
    ROLLBACK TRANSACTION;
END;
GO
UPDATE Members
SET Password = CONVERT(VARCHAR(64), HASHBYTES('SHA2_256',Password),2);
UPDATE Members SET Password = 'pass123' WHERE MembersID = 1;
UPDATE Members SET Password = 'pass123' WHERE MembersID = 2;
UPDATE Members SET Password = 'pass123' WHERE MembersID = 3;
UPDATE Members SET Password = 'pass123' WHERE MembersID = 4;
UPDATE Members SET Password = 'pass123' WHERE MembersID = 5;