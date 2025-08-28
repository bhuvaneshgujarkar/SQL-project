USE LibraryDB;

INSERT INTO Books (title, author, publisher, category, total_copies, available_copies)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Scribner', 'Fiction', 5, 5),
('Data Structures in C', 'Mark Weiss', 'Pearson', 'Education', 3, 3),
('Introduction to Artificial Intelligence', 'Stuart Russell', 'Pearson', 'Education', 2, 2),
('Harry Potter and the Philosopher\'s Stone', 'J.K. Rowling', 'Bloomsbury', 'Fantasy', 4, 4),
('Clean Code', 'Robert C. Martin', 'Prentice Hall', 'Programming', 6, 6);

INSERT INTO Members (full_name, email, phone, address)
VALUES
('Amit Sharma', 'amit@example.com', '9876543210', 'Pune'),
('Priya Verma', 'priya@example.com', '9123456780', 'Mumbai'),
('Rahul Mehta', 'rahul@example.com', '9988776655', 'Delhi'),
('Sneha Nair', 'sneha@example.com', '9112233445', 'Bangalore');

INSERT INTO Librarians (full_name, email, password)
VALUES
('Ravi Kumar', 'ravi@library.com', 'password123'),
('Anita Singh', 'anita@library.com', 'lib@123');

