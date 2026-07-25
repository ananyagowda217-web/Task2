USE LibrarySystem;

INSERT INTO books
(book_title, author_name, genre, published_year, price, availability_status, issued_to)
VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 350.00, 'Available', NULL);

INSERT INTO books
(book_title, author_name, availability_status)
VALUES
('Atomic Habits', 'James Clear', 'Issued');

INSERT INTO books
(book_title, author_name, genre, published_year, price, availability_status, issued_to)
VALUES
('Ikigai', 'Hector Garcia', 'Self Help', 2016, NULL, 'Available', NULL);

UPDATE books
SET availability_status = 'Issued'
WHERE book_id = 1;

UPDATE books
SET price = 299.00
WHERE price IS NULL;

UPDATE books
SET genre = 'Motivational', published_year = 2018
WHERE book_title = 'Atomic Habits';

UPDATE books
SET genre = 'General'
WHERE genre IS NULL;

UPDATE books
SET issued_to = 'Not Issued'
WHERE issued_to IS NULL;

DELETE FROM books
WHERE price IS NULL;

DELETE FROM books
WHERE book_id = 2;

SELECT 
book_id,
book_title,
author_name,
IFNULL(genre, 'Not Mentioned') AS Genre,
IFNULL(issued_to, 'Library') AS Current_Status
FROM books;
SELECT * FROM books;