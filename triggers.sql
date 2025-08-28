-- Use the correct database
USE LibraryDB;

------------------------------------------------------
-- 📌 Trigger 1: When issuing a book, reduce available_copies
------------------------------------------------------
DELIMITER //

CREATE TRIGGER trg_after_issue
AFTER INSERT ON Issued_Books
FOR EACH ROW
BEGIN
    -- Only reduce if status is 'Issued'
    IF NEW.status = 'Issued' THEN
        UPDATE Books
        SET available_copies = available_copies - 1
        WHERE book_id = NEW.book_id;
    END IF;
END //

DELIMITER ;

------------------------------------------------------
-- 📌 Trigger 2: When returning a book, increase available_copies
------------------------------------------------------
DELIMITER //

CREATE TRIGGER trg_after_return
AFTER UPDATE ON Issued_Books
FOR EACH ROW
BEGIN
    -- If status changed to Returned
    IF NEW.status = 'Returned' AND OLD.status = 'Issued' THEN
        UPDATE Books
        SET available_copies = available_copies + 1
        WHERE book_id = NEW.book_id;
    END IF;
END //

DELIMITER ;

------------------------------------------------------
-- 📌 Trigger 3 (Optional): Prevent issuing if no copies are available
------------------------------------------------------
DELIMITER //

CREATE TRIGGER trg_before_issue_check
BEFORE INSERT ON Issued_Books
FOR EACH ROW
BEGIN
    DECLARE copies_left INT;

    SELECT available_copies INTO copies_left
    FROM Books
    WHERE book_id = NEW.book_id;

    IF copies_left <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot issue book: No available copies left!';
    END IF;
END //

DELIMITER ;
