BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW Top5BestSellingBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW CustomerPurchases'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW TopRatedAuthors'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW CustomersWithoutReviews'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW MonthlyRevenueLast6Months'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW BooksWithDiscount'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW EducationBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW PoetryBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW FolkBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW NovelBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW FictionBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW BiographyBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW ComicsBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW SciFiBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW AdventureBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW HistoryBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW VIPCustomers'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP VIEW BooksStockInfo'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'BooksSoldByGenre'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'Top10MostSoldBooks'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN EXECUTE IMMEDIATE 'DROP TABLE Customers CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Authors CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Books CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Purchases CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Reviews CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Delivery CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE MembershipCard CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE BookRequest CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Discount CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE BookReturn CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Location CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE User CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Recreate tables and views

-- Customers table
CREATE TABLE Customers (
    CustomerID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255),
    Member VARCHAR(20),
    DateOfBirth DATE
);


INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C01', 'Prottasha', 'prottasha01@gmail.com', '01710000001', 'Dhaka', 'Y', TO_DATE('2001-05-12','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C02', 'Alisha', 'alisha02@gmail.com', '01710000002', 'Chittagong', 'N', TO_DATE('2003-04-11','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C03', 'Roja', 'roja03@gmail.com', '01710000003', 'Khulna', 'Y', TO_DATE('2002-07-10','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C04', 'Mahdi', 'mahdi04@gmail.com', '01710000004', 'Rajshahi', 'N', TO_DATE('2002-11-02','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C05', 'Sattajit', 'sattajit05@gmail.com', '01710000005', 'Barisal', 'Y', TO_DATE('2001-01-18','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C06', 'Nabila', 'nabila06@gmail.com', '01710000006', 'Sylhet', 'N', TO_DATE('2002-04-30','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C07', 'Lamia', 'lamia07@gmail.com', '01710000007', 'Comilla', 'N', TO_DATE('2002-09-25','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C08', 'Ronim', 'ronim08@gmail.com', '01710000008', 'Narayanganj', 'Y', TO_DATE('2002-12-12','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C09', 'Nehal', 'nehal09@gmail.com', '01710000009', 'Gazipur', 'Y', TO_DATE('2002-06-05','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C10', 'Rafat', 'rafat10@gmail.com', '01710000010', 'Brahmanbaria', 'N', TO_DATE('2002-08-15','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C11', 'Asif', 'asif11@gmail.com', '01710000011', 'Chandpur', 'N', TO_DATE('2002-02-19','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C12', 'Imam', 'imam12@gmail.com', '01710000012', 'Jamalpur', 'Y', TO_DATE('2002-10-03','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C13', 'Nafisa', 'nafisa13@gmail.com', '01710000013', 'Rangpur', 'N', TO_DATE('2002-05-27','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C14', 'Adnan', 'adnan14@gmail.com', '01710000014', 'Mymensingh', 'Y', TO_DATE('2002-09-09','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C15', 'Traupa', 'traupa15@gmail.com', '01710000015', 'Coxs Bazar', 'N', TO_DATE('2002-12-21','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C16', 'Akon', 'akon16@gmail.com', '01710000016', 'Sylhet', 'N', TO_DATE('2002-04-10','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C17', 'Tamanna', 'tamanna17@gmail.com', '01710000017', 'Comilla', 'Y', TO_DATE('2002-06-18','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C18', 'Ibrahim', 'ibrahim18@gmail.com', '01710000018', 'Dhaka', 'N', TO_DATE('2002-01-23','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C19', 'Arni', 'arni19@gmail.com', '01710000019', 'Gazipur', 'N', TO_DATE('2002-09-12','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C20', 'Asma', 'asma20@gmail.com', '01710000020', 'Brahmanbaria', 'Y', TO_DATE('2002-03-05','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C21', 'Tanvir', 'tanvir21@gmail.com', '01710000021', 'Rajshahi', 'N', TO_DATE('2002-07-14','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C22', 'Fariha', 'fariha22@gmail.com', '01710000022', 'Chittagong', 'N', TO_DATE('2002-11-20','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C23', 'Nayeem', 'nayeem23@gmail.com', '01710000023', 'Khulna', 'N', TO_DATE('2002-05-29','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C24', 'Sabiha', 'sabiha24@gmail.com', '01710000024', 'Sylhet', 'N', TO_DATE('2002-12-01','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C25', 'Kamal', 'kamal25@gmail.com', '01710000025', 'Dhaka', 'Y', TO_DATE('2002-02-15','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C26', 'Nazia', 'nazia26@gmail.com', '01710000026', 'Comilla', 'N', TO_DATE('2002-08-08','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C27', 'Fahim', 'fahim27@gmail.com', '01710000027', 'Brahmanbaria', 'N', TO_DATE('2002-06-17','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C28', 'Sumaiya', 'sumaiya28@gmail.com', '01710000028', 'Rajshahi', 'N', TO_DATE('2002-10-30','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C29', 'Asraf', 'asraf29@gmail.com', '01710000029', 'Khulna', 'N', TO_DATE('2002-04-22','YYYY-MM-DD'));
INSERT INTO Customers (CustomerID, Name, Email, Phone, Address, Member, DateOfBirth) VALUES ('C30', 'Jiniya', 'jiniya30@gmail.com', '01710000030', 'Chittagong', 'N', TO_DATE('2002-09-11','YYYY-MM-DD'));


-- Authors table
CREATE TABLE Authors (
    AuthorID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Bio VARCHAR(500)
);


INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A01', 'Rabindranath Tagore', 'Famous Bengali poet, writer, and philosopher.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A02', 'Kazi Nazrul Islam', 'Renowned Bengali poet, musician, and revolutionary.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A03', 'Jasimuddin', 'Bengali poet and folklorist, known for rural themes.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A04', 'Sarat Chandra Chattopadhyay', 'Prolific Bengali novelist and short story writer.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A05', 'Humayun Ahmed', 'Popular Bangladeshi author, dramatist, and filmmaker.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A06', 'Shahriar Kabir', 'Bangladeshi journalist, human rights activist, and author.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A07', 'Syed Shamsul Haque', 'Famous Bengali poet and writer.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A08', 'Antik Mahmud', 'Renowned animator, cartoonist, comic book artist');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A09', 'Moniruzzaman Monir', 'Bengali lyricist and poet.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A10', 'Selina Hossain', 'Renowned Bangladeshi novelist and writer.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A11', 'Muhammed Zafar Iqbal', 'Science fiction writer and academic.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A12', 'Robert Louis Stevenson', 'Scottish novelist, essayist, poet and travel writer.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A13', 'Bibhutibhushan Bandyopadhyay', 'Author of classic Bengali novels.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A14', 'Sunil Gangopadhyay', 'Bengali poet and novelist.');
INSERT INTO Authors (AuthorID, Name, Bio) VALUES ('A15', 'Anisul Hoque', 'Bangladeshi author, journalist, and filmmaker.');



-- Books table
CREATE TABLE Authors (
    BookID VARCHAR(50) PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID VARCHAR(50),
    Price NUMBER NOT NULL CHECK (Price >= 0),
    PublishedYear INT,
    Genre VARCHAR(50),
    Stock NUMBER CHECK (Stock >= 0),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);


INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B01', 'Gitanjali', 'A01', 250, 1910, 'Poetry', 50);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B02', 'Nazrul Geeti', 'A02', 200, 1925, 'Poetry', 40);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B03', 'Nakshi Kanthar Math', 'A03', 180, 1929, 'Folk', 30);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B04', 'Devdas', 'A04', 300, 1917, 'Novel', 60);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B05', 'Himu', 'A05', 600, 1990, 'Fiction', 45);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B06', 'Megh Balaka', 'A06', 180, 1980, 'Biography', 25);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B07', 'Raat Prothom', 'A07', 210, 1975, 'Poetry', 35);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B08', 'Animated Tales', 'A08', 300, 2000, 'Comics', 50);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B09', 'Lyrics of Monir', 'A09', 190, 1985, 'Poetry', 20);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B10', 'Sei Somoy', 'A10', 260, 1982, 'Novel', 55);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B11', 'Cyber Tales', 'A11', 320, 2010, 'Sci-Fi', 40);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B12', 'Treasure Island', 'A12', 650, 1965, 'Adventure', 60);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B13', 'Pather Panchali', 'A13', 350, 1929, 'Novel', 70);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B14', 'First Light', 'A14', 280, 1965, 'Poetry', 25);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B15', 'Maa', 'A15', 230, 1999, 'Fiction', 30);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B16', 'Sunset', 'A01', 200, 1915, 'Poetry', 35);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B17', 'Freedom Songs', 'A02', 180, 1930, 'Poetry', 50);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B18', 'Village Life', 'A03', 190, 1935, 'Folk', 20);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B19', 'Chokher Bali', 'A04', 310, 1919, 'Novel', 45);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B20', 'Shuvro', 'A05', 240, 1992, 'Fiction', 40);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B21', 'Truth Seekers', 'A06', 200, 1982, 'Biography', 35);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B22', 'Evening Tales', 'A07', 220, 1978, 'Poetry', 25);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B23', 'Comic World', 'A08', 300, 2002, 'Comics', 45);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B24', 'Melodies', 'A09', 195, 1988, 'Poetry', 30);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B25', 'Story of Life', 'A10', 270, 1985, 'Novel', 50);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B26', 'Futurescape', 'A11', 330, 2012, 'Sci-Fi', 40);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B27', 'The Master of Ballantrae', 'A12', 800, 1968, 'Adventure', 35);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B28', 'Aparajito', 'A13', 360, 1932, 'Novel', 60);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B29', 'Twilight Poems', 'A14', 285, 1968, 'Poetry', 25);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B30', 'Family Bonds', 'A15', 240, 2000, 'Fiction', 30);

INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B31', 'Medical Admission Guide', NULL, 150, 2024, 'Education', 80);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B32', 'Buet Admission Guide', NULL, 160, 2024, 'Education', 90);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B33', 'Dhaka University Admission Guide', NULL, 170, 2024, 'Education', 85);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B34', 'HSC Mathematic Guide', NULL, 165, 2025, 'Education', 70);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B35', 'HSC Biology Guide', NULL, 155, 2025, 'Education', 75);

INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B36', 'Mystery Night', 'A05', 220, 2005, 'Fiction', 40);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B37', 'Poetic Vibes', 'A01', 200, 1912, 'Poetry', 35);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B38', 'War Stories', 'A02', 210, 1932, 'History', 50);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B39', 'Rural Tales', 'A03', 195, 1938, 'Folk', 25);
INSERT INTO Books (BookID, Title, AuthorID, Price, PublishedYear, Genre, Stock) VALUES ('B40', 'Classic Novel', 'A04', 310, 1920, 'Novel', 45);



-- Purchases table
CREATE TABLE Purchases (
    PurchaseID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50),
    BookID VARCHAR(50),
    PurchaseDate DATE,
    Quantity INT CHECK (Quantity > 0),
    TotalAmount NUMBER CHECK (TotalAmount >= 0),
    PaymentMethod VARCHAR(50) CHECK (PaymentMethod IN ('Cash', 'Card', 'Bkash', 'Nagad')),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);


INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P01', 'C01', 'B01', DATE '2025-03-05', 1, 250, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P02', 'C02', 'B05', DATE '2025-03-06', 2, 1200, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P03', 'C03', 'B10', DATE '2025-03-07', 1, 260, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P04', 'C04', 'B12', DATE '2025-03-08', 1, 650, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P05', 'C05', 'B15', DATE '2025-03-09', 3, 690, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P06', 'C05', 'B20', DATE '2025-03-10', 1, 240, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P07', 'C06', 'B25', DATE '2025-03-11', 1, 270, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P08', 'C06', 'B28', DATE '2025-03-13', 2, 720, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P09', 'C07', 'B30', DATE '2025-03-15', 1, 240, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P10', 'C08', 'B35', DATE '2025-03-20', 1, 155, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P11', 'C09', 'B02', DATE '2025-04-01', 1, 200, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P12', 'C10', 'B03', DATE '2025-04-02', 1, 180, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P13', 'C11', 'B04', DATE '2025-04-03', 2, 600, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P14', 'C12', 'B06', DATE '2025-04-04', 1, 180, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P15', 'C13', 'B07', DATE '2025-04-05', 1, 210, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P16', 'C13', 'B08', DATE '2025-04-10', 1, 300, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P17', 'C13', 'B09', DATE '2025-04-15', 2, 380, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P18', 'C14', 'B11', DATE '2025-04-16', 1, 320, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P19', 'C15', 'B13', DATE '2025-04-18', 1, 350, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P20', 'C15', 'B14', DATE '2025-04-20', 2, 560, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P21', 'C15', 'B16', DATE '2025-05-05', 1, 260, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P22', 'C16', 'B17', DATE '2025-05-08', 1, 180, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P23', 'C17', 'B18', DATE '2025-05-13', 1, 220, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P24', 'C18', 'B19', DATE '2025-05-14', 1, 330, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P25', 'C18', 'B21', DATE '2025-05-17', 3, 750, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P26', 'C18', 'B22', DATE '2025-05-20', 1, 410, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P27', 'C19', 'B23', DATE '2025-05-22', 1, 220, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P28', 'C20', 'B24', DATE '2025-05-28', 2, 660, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P29', 'C21', 'B26', DATE '2025-05-29', 1, 295, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P30', 'C22', 'B27', DATE '2025-05-30', 1, 310, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P31', 'C23', 'B29', DATE '2025-06-01', 2, 640, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P32', 'C23', 'B31', DATE '2025-06-08', 1, 285, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P33', 'C23', 'B32', DATE '2025-06-10', 1, 295, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P34', 'C24', 'B33', DATE '2025-06-14', 1, 420, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P35', 'C25', 'B34', DATE '2025-06-15', 2, 650, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P36', 'C26', 'B36', DATE '2025-06-16', 1, 380, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P37', 'C27', 'B37', DATE '2025-06-17', 1, 250, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P38', 'C28', 'B38', DATE '2025-06-21', 1, 300, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P39', 'C29', 'B39', DATE '2025-06-25', 2, 700, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P40', 'C29', 'B40', DATE '2025-06-27', 1, 310, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P41', 'C29', 'B01', DATE '2025-07-02', 1, 250, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P42', 'C30', 'B02', DATE '2025-07-04', 1, 200, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P43', 'C01', 'B03', DATE '2025-07-07', 1, 180, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P44', 'C02', 'B04', DATE '2025-07-08', 1, 300, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P45', 'C03', 'B05', DATE '2025-07-09', 2, 1200, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P46', 'C04', 'B06', DATE '2025-07-14', 1, 180, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P47', 'C05', 'B07', DATE '2025-07-17', 1, 210, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P48', 'C06', 'B08', DATE '2025-07-25', 1, 300, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P49', 'C07', 'B09', DATE '2025-07-28', 2, 380, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P50', 'C08', 'B10', DATE '2025-08-04', 1, 260, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P51', 'C09', 'B11', DATE '2025-08-05', 1, 320, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P52', 'C10', 'B12', DATE '2025-08-06', 1, 650, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P53', 'C11', 'B13', DATE '2025-08-10', 1, 350, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P54', 'C12', 'B14', DATE '2025-08-12', 2, 560, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P55', 'C13', 'B15', DATE '2025-08-17', 3, 690, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P56', 'C14', 'B16', DATE '2025-08-20', 1, 260, 'Bkash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P57', 'C15', 'B17', DATE '2025-08-21', 1, 180, 'Card');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P58', 'C16', 'B18', DATE '2025-08-22', 1, 220, 'Nagad');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P59', 'C17', 'B19', DATE '2025-08-23', 1, 330, 'Cash');
INSERT INTO Purchases (PurchaseID, CustomerID, BookID, PurchaseDate, Quantity, TotalAmount, PaymentMethod) VALUES ('P60', 'C18', 'B20', DATE '2025-08-24', 1, 240, 'Bkash');


-- Reviews table
CREATE TABLE Reviews (
    ReviewID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50),
    BookID VARCHAR(50),
    Rating NUMBER CHECK (Rating BETWEEN 1 AND 5),
    ReviewComment VARCHAR(500),
    ReviewDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);




INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R01', 'C01', 'B01', 5, 'Maam final e beshi beshi mark diyen', DATE '2024-01-10');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R02', 'C02', 'B05', 4, 'Maam final e beshi beshi mark diyen', DATE '2024-01-12');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R03', 'C03', 'B10', 3, 'Maam final e beshi beshi mark diyen', DATE '2024-01-15');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R04', 'C04', 'B12', 5, 'Maam final e beshi beshi mark diyen', DATE '2024-01-18');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R05', 'C05', 'B15', 4, 'Maam final e beshi beshi mark diyen', DATE '2024-01-20');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R06', 'C06', 'B25', 3, 'Well written.', DATE '2024-01-22');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R07', 'C07', 'B30', 5, 'Loved it!', DATE '2024-01-25');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R08', 'C08', 'B35', 4, 'Good book for beginners.', DATE '2024-01-28');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R09', 'C09', 'B02', 4, 'Interesting read.', DATE '2024-02-01');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R10', 'C10', 'B03', 4, 'Helpful and concise.', DATE '2024-02-03');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R11', 'C11', 'B04', 5, 'Engaging story.', DATE '2024-02-05');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R12', 'C12', 'B06', 3, 'Useful content.', DATE '2024-02-07');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R13', 'C13', 'B07', 4, 'Well structured.', DATE '2024-02-09');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R14', 'C14', 'B11', 4, 'Good read.', DATE '2024-02-11');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R15', 'C15', 'B14', 5, 'Highly recommended.', DATE '2024-02-13');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R16', 'C16', 'B17', 4, 'Informative.', DATE '2024-02-15');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R17', 'C17', 'B18', 5, 'Very interesting.', DATE '2024-02-17');
INSERT INTO Reviews (ReviewID, CustomerID, BookID, Rating, ReviewComment, ReviewDate) VALUES ('R18', 'C18', 'B19', 4, 'Good examples.', DATE '2024-02-19');



-- Delivery table
CREATE TABLE Delivery (
    DeliveryID VARCHAR(50) PRIMARY KEY,
    PurchaseID VARCHAR(50) UNIQUE,
    Status VARCHAR(20) CHECK (Status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled', 'Returned')),
    DeliveryDate DATE,
    Address VARCHAR(255) NOT NULL,
    TrackingNumber VARCHAR(50) UNIQUE,
    FOREIGN KEY (PurchaseID) REFERENCES Purchases(PurchaseID)
);


INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D01', 'P01', 'Pending', DATE '2024-01-10', 'House 12, Dhaka', 'TRK001');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D02', 'P02', 'Shipped', DATE '2024-01-13', 'House 45, Chittagong', 'TRK002');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D03', 'P03', 'Delivered', DATE '2024-01-14', 'House 23, Khulna', 'TRK003');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D04', 'P04', 'Pending', DATE '2024-01-15', 'House 56, Sylhet', 'TRK004');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D05', 'P05', 'Shipped', DATE '2024-01-21', 'House 78, Dhaka', 'TRK005');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D06', 'P06', 'Delivered', DATE '2024-01-18', 'House 78, Dhaka', 'TRK006');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D07', 'P07', 'Pending', DATE '2024-01-16', 'House 34, Chittagong', 'TRK007');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D08', 'P08', 'Shipped', DATE '2024-01-22', 'House 34, Chittagong', 'TRK008');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D09', 'P09', 'Delivered', DATE '2024-01-17', 'House 67, Khulna', 'TRK009');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D10', 'P10', 'Pending', DATE '2024-01-19', 'House 89, Sylhet', 'TRK010');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D11', 'P11', 'Shipped', DATE '2024-02-01', 'House 11, Dhaka', 'TRK011');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D12', 'P12', 'Delivered', DATE '2024-02-02', 'House 22, Chittagong', 'TRK012');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D13', 'P13', 'Pending', DATE '2024-02-03', 'House 33, Khulna', 'TRK013');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D14', 'P14', 'Shipped', DATE '2024-02-04', 'House 44, Sylhet', 'TRK014');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D15', 'P15', 'Delivered', DATE '2024-02-05', 'House 55, Dhaka', 'TRK015');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D16', 'P16', 'Pending', DATE '2024-02-10', 'House 66, Chittagong', 'TRK016');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D17', 'P17', 'Shipped', DATE '2024-02-15', 'House 77, Khulna', 'TRK017');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D18', 'P18', 'Delivered', DATE '2024-02-08', 'House 88, Sylhet', 'TRK018');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D19', 'P19', 'Pending', DATE '2024-02-09', 'House 99, Dhaka', 'TRK019');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D20', 'P20', 'Shipped', DATE '2024-02-18', 'House 10, Chittagong', 'TRK020');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D21', 'P21', 'Delivered', DATE '2024-02-25', 'House 21, Khulna', 'TRK021');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D22', 'P22', 'Pending', DATE '2024-02-12', 'House 32, Sylhet', 'TRK022');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D23', 'P23', 'Shipped', DATE '2024-02-13', 'House 43, Dhaka', 'TRK023');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D24', 'P24', 'Delivered', DATE '2024-02-14', 'House 54, Chittagong', 'TRK024');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D25', 'P25', 'Pending', DATE '2024-02-15', 'House 65, Khulna', 'TRK025');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D26', 'P26', 'Shipped', DATE '2024-02-28', 'House 76, Sylhet', 'TRK026');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D27', 'P27', 'Delivered', DATE '2024-02-17', 'House 87, Dhaka', 'TRK027');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D28', 'P28', 'Pending', DATE '2024-02-18', 'House 98, Chittagong', 'TRK028');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D29', 'P29', 'Shipped', DATE '2024-02-19', 'House 11, Khulna', 'TRK029');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D30', 'P30', 'Delivered', DATE '2024-02-20', 'House 22, Sylhet', 'TRK030');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D31', 'P31', 'Pending', DATE '2024-03-01', 'House 33, Dhaka', 'TRK031');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D32', 'P32', 'Shipped', DATE '2024-03-02', 'House 44, Chittagong', 'TRK032');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D33', 'P33', 'Delivered', DATE '2024-03-03', 'House 55, Khulna', 'TRK033');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D34', 'P34', 'Pending', DATE '2024-03-04', 'House 66, Sylhet', 'TRK034');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D35', 'P35', 'Shipped', DATE '2024-03-05', 'House 77, Dhaka', 'TRK035');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D36', 'P36', 'Delivered', DATE '2024-03-06', 'House 88, Chittagong', 'TRK036');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D37', 'P37', 'Pending', DATE '2024-03-07', 'House 99, Khulna', 'TRK037');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D38', 'P38', 'Shipped', DATE '2024-03-08', 'House 10, Sylhet', 'TRK038');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D39', 'P39', 'Delivered', DATE '2024-03-09', 'House 21, Dhaka', 'TRK039');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D40', 'P40', 'Pending', DATE '2024-03-10', 'House 32, Chittagong', 'TRK040');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D41', 'P41', 'Shipped', DATE '2024-03-11', 'House 43, Khulna', 'TRK041');
INSERT INTO Delivery (DeliveryID, PurchaseID, Status, DeliveryDate, Address, TrackingNumber) VALUES ('D42', 'P42', 'Delivered', DATE '2024-03-12', 'House 54, Sylhet', 'TRK042');


-- MembershipCard table
CREATE TABLE MembershipCard (
    CardID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50) UNIQUE,
    IssueDate DATE NOT NULL,
    ExpiryDate DATE NOT NULL,
    CardType VARCHAR(20) CHECK (CardType IN ('Silver','Gold','Platinum')),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M01', 'C20', DATE '2024-01-01', DATE '2025-01-01', 'Gold');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M02', 'C12', DATE '2024-01-05', DATE '2025-01-05', 'Silver');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M03', 'C17', DATE '2024-01-10', DATE '2025-01-10', 'Gold');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M04', 'C09', DATE '2024-01-12', DATE '2025-01-12', 'Silver');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M05', 'C25', DATE '2024-01-15', DATE '2025-01-15', 'Platinum');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M06', 'C14', DATE '2024-01-18', DATE '2025-01-18', 'Silver');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M07', 'C03', DATE '2024-01-20', DATE '2025-01-20', 'Gold');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M08', 'C08', DATE '2024-01-22', DATE '2025-01-22', 'Platinum');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M09', 'C01', DATE '2024-01-25', DATE '2025-01-25', 'Gold');
INSERT INTO MembershipCard (CardID, CustomerID, IssueDate, ExpiryDate, CardType) VALUES ('M10', 'C05', DATE '2024-01-28', DATE '2025-01-28', 'Platinum');



-- BookRequest table book request for customer
CREATE TABLE BookRequest (
    RequestID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50),
    BookTitle VARCHAR(200) NOT NULL,
    AuthorName VARCHAR(100),
    RequestDate DATE NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO BookRequest (RequestID, CustomerID, BookTitle, AuthorName, RequestDate) VALUES ('R01', 'C02', 'Misir Ali', 'Humayun Ahmed', DATE '2025-05-01');
INSERT INTO BookRequest (RequestID, CustomerID, BookTitle, AuthorName, RequestDate) VALUES ('R02', 'C05', 'Perahin', 'Antik Mahmud', DATE '2025-07-02');
INSERT INTO BookRequest (RequestID, CustomerID, BookTitle, AuthorName, RequestDate) VALUES ('R03', 'C09', 'My Shadow', 'Robert Louis Stevenson', DATE '2025-05-03');
INSERT INTO BookRequest (RequestID, CustomerID, BookTitle, AuthorName, RequestDate) VALUES ('R04', 'C12', 'Duisho Ponchash', 'Antik Mahmud', DATE '2025-08-04');
INSERT INTO BookRequest (RequestID, CustomerID, BookTitle, AuthorName, RequestDate) VALUES ('R05', 'C18', 'Ami Topu', 'Muhammed Zafar Iqbal', DATE '2025-07-05');



-- Discount table
CREATE TABLE Discount (
    DiscountID VARCHAR(50) PRIMARY KEY,
    BookID VARCHAR(50),
    DiscountPercentage NUMBER CHECK (DiscountPercentage >= 0 AND DiscountPercentage <= 100),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);


INSERT INTO Discount (DiscountID, BookID, DiscountPercentage, StartDate, EndDate) VALUES ('D001', 'B01', 10, DATE '2025-08-01', DATE '2025-09-01');
INSERT INTO Discount (DiscountID, BookID, DiscountPercentage, StartDate, EndDate) VALUES ('D002', 'B05', 15, DATE '2025-08-05', DATE '2025-09-05');
INSERT INTO Discount (DiscountID, BookID, DiscountPercentage, StartDate, EndDate) VALUES ('D003', 'B10', 20, DATE '2025-08-10', DATE '2025-09-10');
INSERT INTO Discount (DiscountID, BookID, DiscountPercentage, StartDate, EndDate) VALUES ('D004', 'B15', 25, DATE '2025-08-15', DATE '2025-09-15');



-- BookReturn table return request for customer
CREATE TABLE BookReturn (
    ReturnID VARCHAR(50) PRIMARY KEY,
    PurchaseID VARCHAR(50),
    ReturnDate DATE NOT NULL,
    Reason VARCHAR(500),
    FOREIGN KEY (PurchaseID) REFERENCES Purchases(PurchaseID)
);


INSERT INTO BookReturn (ReturnID, PurchaseID, ReturnDate, Reason) VALUES ('BR01', 'P03', DATE '2025-08-20', 'Book damaged during delivery');
INSERT INTO BookReturn (ReturnID, PurchaseID, ReturnDate, Reason) VALUES ('BR02', 'P17', DATE '2025-08-22', 'Wrong edition received');


CREATE TABLE Location ( 
    LocationID VARCHAR(50) PRIMARY KEY, 
    CustomerID VARCHAR(50), 
    Address VARCHAR(200) NOT NULL, 
    Latitude DECIMAL(10,6), 
    Longitude DECIMAL(10,6), 
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) 
);

INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L01', 'C01', 'Dhaka', 23.810331, 90.412521);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L02', 'C02', 'Chittagong', 22.356852, 91.783180);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L03', 'C03', 'Khulna', 22.845640, 89.540329);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L04', 'C04', 'Rajshahi', 24.363588, 88.624138);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L05', 'C05', 'Barisal', 22.701002, 90.353455);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L06', 'C06', 'Sylhet', 24.894900, 91.868700);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L07', 'C07', 'Comilla', 23.460700, 91.180900);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L08', 'C08', 'Narayanganj', 23.623800, 90.500000);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L09', 'C09', 'Gazipur', 23.999900, 90.420300);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L10', 'C10', 'Brahmanbaria', 23.957100, 91.111900);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L11', 'C11', 'Chandpur', 23.2250228, 90.6547361);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L12', 'C12', 'Jamalpur', 25.083400, 89.785400);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L13', 'C13', 'Rangpur', 25.746000, 89.251000);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L14', 'C14', 'Mymensingh', 24.747100, 90.420300);
INSERT INTO Location (LocationID, CustomerID, Address, Latitude, Longitude) VALUES ('L15', 'C15', 'Coxs Bazar', 21.427200, 92.005800);


CREATE TABLE "User" (
    user_id        INTEGER PRIMARY KEY,
    user_name      VARCHAR2(64) NOT NULL,
    user_pass      VARCHAR2(20) NOT NULL,
    user_role      VARCHAR2(20),
    user_activated NUMBER(1)
);

INSERT INTO "User" (user_id, user_name, user_pass, user_role, user_activated)
VALUES (1, 'alisha', '123', 'admin', 1);

INSERT INTO "User" (user_id, user_name, user_pass, user_role, user_activated)
VALUES (2, 'tamanna', '456', 'accountant', 1);

INSERT INTO "User" (user_id, user_name, user_pass, user_role, user_activated)
VALUES (3, 'roja', '789', 'customer', 1);



-- View: Top 5 best-selling books
CREATE OR REPLACE VIEW Top5BestSellingBooks AS
SELECT b.BookID, b.Title, a.Name AS Author, SUM(p.Quantity) AS TotalSold
FROM Purchases p
JOIN Books b ON p.BookID = b.BookID
JOIN Authors a ON b.AuthorID = a.AuthorID
GROUP BY b.BookID, b.Title, a.Name
ORDER BY TotalSold DESC
FETCH FIRST 5 ROWS ONLY;



CREATE OR REPLACE VIEW Top10MostSoldBooks AS
SELECT b.BookID, b.Title, COUNT(p.PurchaseID) AS Total_Sales
FROM Purchases p
JOIN Books b ON p.BookID = b.BookID
GROUP BY b.BookID, b.Title
ORDER BY Total_Sales DESC
FETCH FIRST 10 ROWS ONLY;



-- View: All books purchased by each customer
CREATE OR REPLACE VIEW CustomerPurchases AS
SELECT c.CustomerID, c.Name AS CustomerName, b.BookID, b.Title, p.Quantity, p.PurchaseDate
FROM Customers c
JOIN Purchases p ON c.CustomerID = p.CustomerID
JOIN Books b ON p.BookID = b.BookID
ORDER BY c.CustomerID, p.PurchaseDate;



-- View: Authors with average rating above 4.0
CREATE OR REPLACE VIEW TopRatedAuthors AS
SELECT a.AuthorID, a.Name, a.Bio, AVG(r.Rating) AS AvgRating
FROM Authors a
JOIN Books b ON a.AuthorID = b.AuthorID
JOIN Reviews r ON b.BookID = r.BookID
GROUP BY a.AuthorID, a.Name, a.Bio
HAVING AVG(r.Rating) > 4.0;



-- View: Customers who never wrote a review
CREATE OR REPLACE VIEW CustomersWithoutReviews AS
SELECT c.CustomerID, c.Name, c.Email
FROM Customers c
LEFT JOIN Reviews r ON c.CustomerID = r.CustomerID
WHERE r.ReviewID IS NULL;



-- View: Monthly total revenue for last 6 months
CREATE OR REPLACE VIEW MonthlyRevenueLast6Months AS
SELECT TO_CHAR(p.PurchaseDate, 'YYYY-MM') AS Month, SUM(p.TotalAmount) AS TotalRevenue
FROM Purchases p
WHERE p.PurchaseDate >= ADD_MONTHS(CURRENT_DATE, -6)
GROUP BY TO_CHAR(p.PurchaseDate, 'YYYY-MM')
ORDER BY Month;




CREATE OR REPLACE VIEW BooksWithDiscount AS
SELECT b.BookID, b.Title, b.Price AS OriginalPrice,
       d.DiscountPercentage, d.StartDate, d.EndDate,
       ROUND(b.Price - (b.Price * d.DiscountPercentage / 100), 2) AS DiscountedPrice
FROM Books b
JOIN Discount d ON b.BookID = d.BookID
WHERE SYSDATE BETWEEN d.StartDate AND d.EndDate;




-- View for Education books
CREATE OR REPLACE VIEW EducationBooks AS
SELECT * FROM Books 
WHERE Genre = 'Education';



-- View for Poetry books
CREATE OR REPLACE VIEW PoetryBooks AS
SELECT * FROM Books 
WHERE Genre = 'Poetry';



-- View for Folk books
CREATE OR REPLACE VIEW FolkBooks AS
SELECT * FROM Books 
WHERE Genre = 'Folk';



-- View for Novel books
CREATE OR REPLACE VIEW NovelBooks AS
SELECT * FROM Books 
WHERE Genre = 'Novel';



-- View for Fiction books
CREATE OR REPLACE VIEW FictionBooks AS
SELECT * FROM Books 
WHERE Genre = 'Fiction';



-- View for Biography books
CREATE OR REPLACE VIEW BiographyBooks AS
SELECT * FROM Books 
WHERE Genre = 'Biography';



-- View for Comics books
CREATE OR REPLACE VIEW ComicsBooks AS
SELECT * FROM Books 
WHERE Genre = 'Comics';




-- View for Sci-Fi books
CREATE OR REPLACE VIEW SciFiBooks AS
SELECT * FROM Books 
WHERE Genre = 'Sci-Fi';



-- View for Adventure books
CREATE OR REPLACE VIEW AdventureBooks AS
SELECT * FROM Books 
WHERE Genre = 'Adventure';



-- View for History books
CREATE OR REPLACE VIEW HistoryBooks AS
SELECT * FROM Books 
WHERE Genre = 'History';



CREATE OR REPLACE VIEW VIPCustomers AS
SELECT c.CustomerID, c.Name AS CustomerName, c.Email, SUM(p.TotalAmount) AS TotalPurchaseAmount
FROM Customers c
JOIN Purchases p ON c.CustomerID = p.CustomerID
GROUP BY c.CustomerID, c.Name, c.Email
HAVING SUM(p.TotalAmount) >= 1000;



CREATE OR REPLACE VIEW BooksStockInfo AS
SELECT Title, Stock
FROM Books;


CREATE OR REPLACE VIEW BooksSoldByGenre AS
SELECT b.Genre, COUNT(*) AS BooksSold
FROM Purchases p
JOIN Books b ON p.BookID = b.BookID
GROUP BY b.Genre
ORDER BY BooksSold DESC;
