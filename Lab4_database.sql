create database Online_Bookstore;

use Online_Bookstore;
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50)
);

 CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(150) NOT NULL,
    Genre VARCHAR(50),
    Price DECIMAL(6,2),
    Stock INT,
    AuthorID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);
--
-- -- Insert Authors
INSERT INTO Authors (Name, Country) VALUES
('Theany','Cambodia'),
('Nary', 'Japan'),
('Socheat', 'Korea'),
('Srey Nich', 'USA'),
('Socheata', 'Nigeria');
-- 
-- -- Insert Books
INSERT INTO Books (Title, Genre, Price, Stock, AuthorID) VALUES
('Harry Potter and the Philosopher\'s Stone', 'Fantasy', 19.99, 50, 1),
('Harry Potter and the Chamber of Secrets', 'Fantasy', 21.99, 30, 1),
('Norwegian Wood', 'Romance', 14.99, 40, 2),
('Kafka on the Shore', 'Fiction', 18.50, 25, 2),
('One Hundred Years of Solitude', 'Fiction', 22.99, 20, 3),
('Love in the Time of Cholera', 'Romance', 17.50, 15, 3),
('The Shining', 'Horror', 15.99, 35, 4),
('It', 'Horror', 24.99, 10, 4),
('Americanah', 'Fiction', 16.99, 45, 5),
('Half of a Yellow Sun', 'Historical Fiction', 20.00, 12, 5);


SELECT * FROM Books;
SELECT * FROM Authors;



SELECT * FROM Authors WHERE country = 'Cambodia';
SELECT * FROM Authors WHERE country = 'Japan';
SELECT * FROM Authors WHERE country = 'Korea';
SELECT * FROM Authors WHERE country = 'USA';
SELECT * FROM Authors WHERE country = 'Nigeria';



SELECT * FROM Books WHERE genre = 'Fantasy';


SELECT * FROM Books WHERE price > 10;


SELECT * FROM Books WHERE stock < 20;


SELECT * FROM Books WHERE price < 15 AND stock > 50;


SELECT B.* FROM Books B JOIN Authors A ON B.AuthorID = A.AuthorID WHERE A.country = 'Cambodia' OR A.country = 'Japan';


SELECT * FROM Books WHERE NOT genre = 'Romance';

SELECT * FROM Books WHERE stock BETWEEN 20 AND 100;


SELECT * FROM Books WHERE price BETWEEN 8 AND 12;

SELECT * FROM Books ORDER BY price ASC;


SELECT * FROM Books ORDER BY stock DESC;


SELECT * FROM Books ORDER BY price ASC LIMIT 3;

SELECT * FROM Books ORDER BY price DESC LIMIT 5;


SELECT B.title, A.name FROM Books B JOIN Authors A ON B.AuthorID = A.AuthorID ORDER BY A.name, B.title;


SELECT * FROM Books WHERE title LIKE '%Adventure%';


SELECT A.name, COUNT(B.AuthorID) AS book_count FROM Authors A JOIN Books B ON A.AuthorID = B.AuthorID GROUP BY A.name HAVING COUNT(B.AuthorID) > 1;


SELECT AVG(B.price) FROM Books B JOIN Authors A ON B.AuthorID = A.AuthorID WHERE A.country = 'United States';


SELECT * FROM Books ORDER BY price DESC LIMIT 1;


SELECT SUM(stock) FROM Books WHERE genre = 'Fantasy';


