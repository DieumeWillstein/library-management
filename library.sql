-- library.sql
-- Creates the library_db database, tables, and sample data

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Drop tables if they exist
DROP TABLE IF EXISTS fine_payments, reservations, loans, librarians, members, book_categories, book_authors, books, categories, authors;

-- Authors
CREATE TABLE authors (
  author_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  bio TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Categories
CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
) ENGINE=InnoDB;

-- Books
CREATE TABLE books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  isbn VARCHAR(20) NOT NULL UNIQUE,
  title VARCHAR(255) NOT NULL,
  publisher VARCHAR(150),
  published_year YEAR,
  total_copies INT DEFAULT 1,
  available_copies INT DEFAULT 1,
  shelf_location VARCHAR(50),
  summary TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Book-Authors junction
CREATE TABLE book_authors (
  book_id INT,
  author_id INT,
  PRIMARY KEY (book_id, author_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Book-Categories junction
CREATE TABLE book_categories (
  book_id INT,
  category_id INT,
  PRIMARY KEY (book_id, category_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Members
CREATE TABLE members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(50),
  address TEXT,
  membership_type VARCHAR(50),
  joined_date DATE,
  active BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

-- Librarians
CREATE TABLE librarians (
  librarian_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  hired_date DATE,
  role VARCHAR(100)
) ENGINE=InnoDB;

-- Loans
CREATE TABLE loans (
  loan_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT,
  member_id INT,
  librarian_id INT,
  checkout_date DATE,
  due_date DATE,
  return_date DATE,
  status VARCHAR(50),
  fine_amount DECIMAL(8,2) DEFAULT 0,
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
  FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Reservations
CREATE TABLE reservations (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT,
  member_id INT,
  reserved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at DATE,
  status VARCHAR(50),
  notified BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Fine Payments
CREATE TABLE fine_payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  loan_id INT,
  amount DECIMAL(8,2) NOT NULL,
  payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  paid_by INT,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id) ON DELETE CASCADE,
  FOREIGN KEY (paid_by) REFERENCES members(member_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Sample data
INSERT INTO authors (first_name, last_name, bio) VALUES
('George', 'Orwell', 'Author of 1984 and Animal Farm'),
('Jane', 'Austen', 'Author of Pride and Prejudice');

INSERT INTO categories (name, description) VALUES
('Fiction', 'Fictional works'),
('History', 'Historical books');

INSERT INTO books (isbn, title, publisher, published_year, total_copies, available_copies, shelf_location, summary) VALUES
('9780451524935', '1984', 'Secker & Warburg', 1949, 5, 5, 'A1', 'Dystopian novel'),
('9780141439518', 'Pride and Prejudice', 'T. Egerton', 1813, 3, 3, 'B2', 'Romantic novel');

INSERT INTO book_authors VALUES
(1, 1),
(2, 2);

INSERT INTO book_categories VALUES
(1, 1),
(2, 1);

INSERT INTO members (first_name, last_name, email, phone, address, membership_type, joined_date) VALUES
('John', 'Doe', 'john@example.com', '1234567890', '123 Main St', 'Standard', '2024-01-01'),
('Mary', 'Smith', 'mary@example.com', '0987654321', '456 Elm St', 'Premium', '2024-02-01');

INSERT INTO librarians (first_name, last_name, email, hired_date, role) VALUES
('Alice', 'Brown', 'alice@example.com', '2023-06-01', 'Manager');

INSERT INTO loans (book_id, member_id, librarian_id, checkout_date, due_date, status) VALUES
(1, 1, 1, '2024-03-01', '2024-03-15', 'Borrowed');

INSERT INTO reservations (book_id, member_id, expires_at, status) VALUES
(2, 2, '2024-03-10', 'Active');

INSERT INTO fine_payments (loan_id, amount, paid_by) VALUES
(1, 5.00, 1);

