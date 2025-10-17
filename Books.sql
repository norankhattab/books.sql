CREATE TABLE Books(
    book_id INT PRIMARY KEY NOT NULL,
    title VARCHAR(50),
    author VARCHAR(50),
    published_year INT,
    genre VARCHAR(20)
);

CREATE TABLE Members(
    member_id INT PRIMARY KEY NOT NULL,
    name VARCHAR(50),
    join_date DATE
);

CREATE TABLE Loans(
    loan_id INT PRIMARY KEY NOT NULL,
    book_id INT,
    member_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Books(book_id, title, author, published_year, genre)
VALUES 
    (1,'1984','George Orwell',1949,'Dystopian'),
    (2,'To Kill a Mockingbird','Harper Lee',1960,'Fiction'),
    (3,'The Great Gatsby','F. Scott Fitzgerald',1925,'Fiction'),
    (4,'The Catcher in the Rye','J.D. Salinger',1951,'Fiction');

INSERT INTO Members(member_id, name, join_date)
VALUES
    (1,'Alice Johnson','2022-01-15'),
    (2,'Bob Smith','2023-03-22'),
    (3,'Charlie Brown','2023-06-10');

INSERT INTO Loans(loan_id, book_id, member_id, loan_date, return_date)
VALUES
    (1,1,1,'2023-01-10','2023-01-24'),
    (2,2,2,'2023-04-01','2023-04-15'),
    (3,3,1,'2023-05-05',NULL);
    
    select*from members
    where join_date>'2023-01-10';
    
    select author, Count(*)
    from Books
    group by author;
    
    SELECT * 
    FROM Books
	WHERE  title = 'The Great Gatsby';

    SELECT Loans.loan_id, Members.name, Books.title, Loans.loan_date, Loans.return_date
FROM Loans
JOIN Members ON Loans.member_id = Members.member_id
JOIN Books ON Loans.book_id = Books.book_id;


 SELECT Loans.loan_id, Members.name, Books.title, Loans.loan_date, Loans.return_date
FROM Loans
JOIN Members ON Loans.member_id = Members.member_id
JOIN Books ON Loans.book_id = Books.book_id
where Loans.return_date IS NULL;

 SELECT Members.name, COUNT(Loans.loan_id) AS total_loans
FROM Members
JOIN Loans ON Members.member_id = Loans.member_id
GROUP BY Members.name;

SELECT Books.title, COUNT(Loans.loan_id) AS total_loans
FROM Books
JOIN Loans ON Books.book_id = Loans.book_id
GROUP BY Books.title
ORDER BY total_loans DESC;

SELECT Members.name
FROM Members
JOIN Loans ON Members.member_id = Loans.member_id
JOIN Books ON Loans.book_id = Books.book_id
WHERE Books.published_year < 1950;

-- Find members who have borrowed books from every genre
SELECT member_id
FROM loans
JOIN books ON loans.book_id = books.book_id
GROUP BY member_id
HAVING COUNT(DISTINCT books.genre) = (SELECT COUNT(DISTINCT genre) FROM books);


-- List all books along with their loan count and the most recent loan date
SELECT b.book_id, b.title, 
       COUNT(l.loan_id) AS loan_count,
       MAX(l.loan_date) AS most_recent_loan
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title;








