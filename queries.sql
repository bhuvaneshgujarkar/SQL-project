-- Use the correct database
USE LibraryDB;

------------------------------------------------------
-- 📌 BOOK MANAGEMENT QUERIES
------------------------------------------------------

-- 1. View all books
SELECT * FROM Books;

-- 2. Search books by title/author/category (example: search "Harry")
SELECT * FROM Books 
WHERE title LIKE '%Harry%' OR author LIKE '%Harry%' OR category LIKE '%Harry%';

-- 3. Add a new book
INSERT INTO Books (title, author, publisher, category, total_copies, available_copies)
VALUES ('Operating System Concepts', 'Abraham Silberschatz', 'Wiley', 'Education', 3, 3);

-- 4. Update book details
UPDATE Books 
SET total_copies = 10, available_copies = 10 
WHERE book_id = 5;

-- 5. Delete a book
DELETE FROM Books WHERE book_id = 5;

------------------------------------------------------
-- 📌 MEMBER MANAGEMENT QUERIES
------------------------------------------------------

-- 6. View all members
SELECT * FROM Members;

-- 7. Register a new member
INSERT INTO Members (full_name, email, phone, address)
VALUES ('Karan Joshi', 'karan@example.com', '9001122334', 'Hyderabad');

-- 8. Update member details
UPDATE Members
SET phone = '9998887776', address = 'Chennai'
WHERE member_id = 2;

-- 9. Delete a member
DELETE FROM Members WHERE member_id = 4;

------------------------------------------------------
-- 📌 ISSUE & RETURN QUERIES
------------------------------------------------------

-- 10. Issue a book (example: member 1 issues book 3)
INSERT INTO Issued_Books (book_id, member_id, due_date)
VALUES (3, 1, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY));

-- Also update available copies
UPDATE Books SET available_copies = available_copies - 1 WHERE book_id = 3;

-- 11. Return a book (example: issue_id = 1)
UPDATE Issued_Books
SET return_date = CURRENT_DATE, status = 'Returned'
WHERE issue_id = 1;

-- Also update available copies
UPDATE Books SET available_copies = available_copies + 1 
WHERE book_id = (SELECT book_id FROM Issued_Books WHERE issue_id = 1);

------------------------------------------------------
-- 📌 REPORTS & ANALYTICS QUERIES
------------------------------------------------------

-- 12. List all currently issued books
SELECT i.issue_id, b.title, m.full_name, i.issue_date, i.due_date, i.status
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id
WHERE i.status = 'Issued';

-- 13. List overdue books (not returned and past due_date)
SELECT i.issue_id, b.title, m.full_name, i.due_date
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id
WHERE i.status = 'Issued' AND i.due_date < CURRENT_DATE;

-- 14. Most borrowed books (top 5)
SELECT b.title, COUNT(*) AS times_borrowed
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 5;

-- 15. Member borrowing history (example: member_id = 1)
SELECT i.issue_id, b.title, i.issue_date, i.due_date, i.return_date, i.status
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
WHERE i.member_id = 1;
