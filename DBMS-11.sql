
-- Drop tables for clean testing (run these to reset the schema)
DROP TABLE Purchase CASCADE CONSTRAINTS;
DROP TABLE Book CASCADE CONSTRAINTS;
DROP TABLE Customer CASCADE CONSTRAINTS;
DROP TABLE Genre CASCADE CONSTRAINTS;

-- TABLE CREATION FOR TASK 2
CREATE TABLE Genre (
    genreCode   VARCHAR2(3)     NOT NULL,
    title       VARCHAR2(50)    NOT NULL,
    CONSTRAINT genre_pk       PRIMARY KEY (genreCode),
    CONSTRAINT genre_title_uk UNIQUE (title)
);

CREATE TABLE Customer (
    customerId      VARCHAR2(20)    NOT NULL,
    name            VARCHAR2(50)    NOT NULL,
    emailAddress    VARCHAR2(100)   NOT NULL,
    CONSTRAINT customer_pk       PRIMARY KEY (customerId),
    CONSTRAINT customer_email_uk UNIQUE (emailAddress)
);

CREATE TABLE Book (
    bookId      VARCHAR2(4)     NOT NULL,
    title       VARCHAR2(100)   NOT NULL,
    genreCode   VARCHAR2(3)     NOT NULL,
    price       NUMBER(5,2)     NOT NULL,
    CONSTRAINT book_pk        PRIMARY KEY (bookId),
    CONSTRAINT book_genre_fk  FOREIGN KEY (genreCode) REFERENCES Genre(genreCode),
    CONSTRAINT book_price_chk CHECK (price > 0)
);

CREATE TABLE Purchase (
    customerId      VARCHAR2(20)    NOT NULL,
    bookId          VARCHAR2(4)     NOT NULL,
    purchaseDate    DATE            NOT NULL,
    CONSTRAINT purchase_pk          PRIMARY KEY (customerId, bookId, purchaseDate),
    CONSTRAINT purchase_customer_fk FOREIGN KEY (customerId) REFERENCES Customer(customerId),
    CONSTRAINT purchase_book_fk     FOREIGN KEY (bookId) REFERENCES Book(bookId)
);


-- INSERTING DATA
-- Genres
INSERT INTO Genre (genreCode, title) VALUES ('G01', 'Romance');
INSERT INTO Genre (genreCode, title) VALUES ('G02', 'Science Fiction');
INSERT INTO Genre (genreCode, title) VALUES ('G03', 'Science');

-- Customers (plus peter456 for query tests)
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('john101',  'John Doe',    'john.doe@gmail.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('amy203',   'Amy Smith',   'amy_smith@yahoo.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('rob313',   'Rob Banks',   'rob313@hotmail.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('nina019',  'Nina Patel',  'nina019@live.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('chris777', 'Chris Fox',   'chris777@outlook.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('emma009',  'Emma Stone',  'emma009@rediffmail.com');
INSERT INTO Customer (customerId, name, emailAddress) VALUES ('peter456', 'Peter Jones', 'peter.jones@email.com');

-- Books (plus Foundation and 1984)
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B001', 'The Time Machine',        'G02', 4.99);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B002', 'Pride and Prejudice',     'G01', 5.99);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B003', 'The Selfish Gene',        'G03', 6.49);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B004', 'Dune',                    'G02', 7.99);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B005', 'A Brief History of Time', 'G03', 8.50);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B007', 'The Great Gatsby',        'G01', 5.49);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B006', 'Foundation',              'G02', 6.99);
INSERT INTO Book (bookId, title, genreCode, price) VALUES ('B008', '1984',                    'G02', 5.99);

-- Purchases (plus 3 extra records)
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('john101',  'B002', TO_DATE('2022-07-01', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('amy203',   'B001', TO_DATE('2022-08-15', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('rob313',   'B003', TO_DATE('2022-09-03', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('nina019',  'B005', TO_DATE('2022-09-05', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('chris777', 'B004', TO_DATE('2022-10-10', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('john101',  'B001', TO_DATE('2022-10-12', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('emma009',  'B007', TO_DATE('2022-11-01', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('peter456', 'B006', TO_DATE('2022-11-15', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('amy203',   'B006', TO_DATE('2022-12-05', 'YYYY-MM-DD'));
INSERT INTO Purchase (customerId, bookId, purchaseDate) VALUES ('john101',  'B008', TO_DATE('2022-12-10', 'YYYY-MM-DD'));
COMMIT;

-- TABLE VERIFICATION (Task 2 Output)
-- These queries show the completed tables with all inserted data.
SELECT * FROM Genre;
SELECT * FROM Customer;
SELECT * FROM Book;
SELECT * FROM Purchase;


-- QUERIES FOR TASK 3

-- Query A: books ordered by title
SELECT bookId, title, genreCode
FROM Book
ORDER BY title ASC;

-- Query B: count distinct customers for science/science fiction
SELECT COUNT(DISTINCT p.customerId) AS distinct_customer_count
FROM Purchase p
JOIN Book b ON p.bookId = b.bookId
JOIN Genre g ON b.genreCode = g.genreCode
WHERE g.title IN ('Science Fiction', 'Science');

-- Query C: purchases per genre
SELECT g.title AS genre_title, COUNT(p.bookId) AS total_purchases
FROM Genre g
JOIN Book b ON g.genreCode = b.genreCode
JOIN Purchase p ON b.bookId = p.bookId
GROUP BY g.title
ORDER BY total_purchases DESC;

-- Query D: genres with > 1 purchase
SELECT g.title AS genre_title
FROM Genre g
JOIN Book b ON g.genreCode = b.genreCode
JOIN Purchase p ON b.bookId = p.bookId
GROUP BY g.title
HAVING COUNT(p.bookId) > 1
ORDER BY g.title;
