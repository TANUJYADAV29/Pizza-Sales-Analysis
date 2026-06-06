CREATE DATABASE library;

USE library;

CREATE TABLE books (
book_id INT  Primary Key Auto_Increment,
title VARCHAR(100) NOT NULL,
author VARCHAR(50) NOT NULL,
published_year YEAR,
price DECIMAL(8, 2));

INSERT INTO books VALUES 
(101,'The Alchemist', 'Paulo Coelho', 1988, 350.00),
(102,'To Kill a Mockingbird', 'Harper Lee', 1960, 450.00),
(103,'1984', 'George Orwell', 1949, 300.00);

UPDATE books SET 
price = 400 WHERE title = '1984';

DELETE FROM books 
WHERE title = 'To kill a Mockingbird';

ALTER TABLE books 
ADD COLUMN genre varchar(30) NOT NULL;

UPDATE books SET
genre = 'Fiction' WHERE title = 'The Alchemist';

UPDATE books SET
genre = 'Dystopian' WHERE title = '1984';

SELECT book_id,title,author,genre FROM books;