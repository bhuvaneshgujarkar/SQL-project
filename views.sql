-- Use the correct database
USE LibraryDB;

------------------------------------------------------
-- 📌 View 1: Available Books (only books with copies > 0)
------------------------------------------------------
CREATE OR REPLACE VIEW view_available_books AS
SELECT book_id, title, author, category, available_copies
FROM Books
WHERE available_copies > 0;

------------------------------------------------------
-- 📌 View 2: Currently Issued Books
------------------------------------------------------
CREATE OR REPLACE VIEW view_issued_books AS
SELECT i.issue_id, b.title, m.full_name AS member, i.issue_date, i.due_date
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id
WHERE i.status = 'Issued';

------------------------------------------------------
-- 📌 View 3: Overdue Books (issued but not returned & past due date)
------------------------------------------------------
CREATE OR REPLACE VIEW view_overdue_books AS
SELECT i.issue_id, b.title, m.full_name AS member, i.due_date
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id
WHERE i.status = 'Issued' AND i.due_date < CURRENT_DATE;

------------------------------------------------------
-- 📌 View 4: Most Borrowed Books (ranked by borrow count)
------------------------------------------------------
CREATE OR REPLACE VIEW view_most_borrowed AS
SELECT b.title, COUNT(*) AS times_borrowed
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC;

------------------------------------------------------
-- 📌 View 5: Member Borrowing History (all members)
------------------------------------------------------
CREATE OR REPLACE VIEW view_member_history AS
SELECT m.full_name AS member, b.title, i.issue_date, i.due_date, i.return_date, i.status
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id
ORDER BY m.full_name, i.issue_date DESC;
