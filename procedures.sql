-- Use the correct database
USE LibraryDB;

------------------------------------------------------
-- 📌 Procedure 1: Issue a Book
-- Params: member_id, book_id, no. of days to borrow
------------------------------------------------------
DELIMITER //

CREATE PROCEDURE issue_book (
    IN p_member_id INT,
    IN p_book_id INT,
    IN p_days INT
)
BEGIN
    DECLARE copies_left INT;

    -- Check if copies are available
    SELECT available_copies INTO copies_left
    FROM Books
    WHERE book_id = p_book_id;

    IF copies_left <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No copies available for this book!';
    ELSE
        -- Insert into Issued_Books
        INSERT INTO Issued_Books (book_id, member_id, due_date, status)
        VALUES (p_book_id, p_member_id, DATE_ADD(CURRENT_DATE, INTERVAL p_days DAY), 'Issued');
    END IF;
END //

DELIMITER ;

------------------------------------------------------
-- 📌 Procedure 2: Return a Book
-- Params: issue_id
------------------------------------------------------
DELIMITER //

CREATE PROCEDURE return_book (
    IN p_issue_id INT
)
BEGIN
    -- Update issued_books status
    UPDATE Issued_Books
    SET return_date = CURRENT_DATE, status = 'Returned'
    WHERE issue_id = p_issue_id AND status = 'Issued';
END //

DELIMITER ;

------------------------------------------------------
-- 📌 Procedure 3: Search Books
-- Params: keyword (title/author/category)
------------------------------------------------------
DELIMITER //

CREATE PROCEDURE search_books (
    IN p_keyword VARCHAR(100)
)
BEGIN
    SELECT * FROM Books
    WHERE title LIKE CONCAT('%', p_keyword, '%')
       OR author LIKE CONCAT('%', p_keyword, '%')
       OR category LIKE CONCAT('%', p_keyword, '%');
END //

DELIMITER ;

------------------------------------------------------
-- 📌 Procedure 4: Member History
-- Params: member_id
------------------------------------------------------
DELIMITER //

CREATE PROCEDURE member_history (
    IN p_member_id INT
)
BEGIN
    SELECT i.issue_id, b.title, i.issue_date, i.due_date, i.return_date, i.status
    FROM Issued_Books i
    JOIN Books b ON i.book_id = b.book_id
    WHERE i.member_id = p_member_id;
END //

DELIMITER ;
