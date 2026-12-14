CREATE TABLE categories (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE bookshelves (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE books (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    categories_id INT NOT NULL REFERENCES categories(id),
    bookshelves_id INT NOT NULL REFERENCES bookshelves(id),
    title VARCHAR(100),
    author VARCHAR(50),
    publisher VARCHAR(50),
    publication_year SMALLINT
);

CREATE TABLE librarians (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50),
    phone_number VARCHAR(15)
);

CREATE TABLE book_loans (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    librarians_id INT NOT NULL REFERENCES librarians(id),
    books_id INT NOT NULL REFERENCES books(id),
    name VARCHAR(50),
    borrow_date DATE,
    due_date DATE,
    return_date DATE
);

INSERT INTO categories (name) VALUES
('Novel'),
('Teknologi'),
('Sejarah'),
('Sains'),
('Agama'),
('Pendidikan'),
('Biografi'),
('Komik'),
('Ekonomi'),
('Psikologi');

INSERT INTO bookshelves (name) VALUES
('Rak A1'),
('Rak A2'),
('Rak B1'),
('Rak B2'),
('Rak C1'),
('Rak C2'),
('Rak D1'),
('Rak D2'),
('Rak E1'),
('Rak E2');

INSERT INTO books (categories_id, bookshelves_id, title, author, publisher, publication_year) VALUES
(1, 1, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005),
(2, 2, 'Clean Code', 'Robert C. Martin', 'Prentice Hall', 2008),
(3, 3, 'Sejarah Indonesia Modern', 'M.C. Ricklefs', 'Serambi', 2008),
(4, 4, 'A Brief History of Time', 'Stephen Hawking', 'Bantam Books', 1988),
(5, 5, 'La Tahzan', 'Aidh al-Qarni', 'Qisthi Press', 2003),
(6, 6, 'Sekolahnya Manusia', 'Munif Chatib', 'Kaifa', 2009),
(7, 7, 'Steve Jobs', 'Walter Isaacson', 'Simon & Schuster', 2011),
(8, 8, 'Si Juki', 'Faza Meonk', 'Bukune', 2011),
(9, 9, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Warner Books', 2000),
(10, 10, 'Filosofi Teras', 'Henry Manampiring', 'Kompas', 2018);

INSERT INTO librarians (name, phone_number) VALUES
('Andi Saputra', '081200000001'),
('Budi Santoso', '081200000002'),
('Citra Lestari', '081200000003'),
('Dewi Anggraini', '081200000004'),
('Eko Prasetyo', '081200000005'),
('Fitri Handayani', '081200000006'),
('Gilang Ramadhan', '081200000007'),
('Hana Pertiwi', '081200000008'),
('Indra Wijaya', '081200000009'),
('Joko Susilo', '081200000010');

INSERT INTO book_loans (librarians_id, books_id, name, borrow_date, due_date, return_date) VALUES
(1, 1, 'Rina', '2026-11-02', '2026-11-09', '2026-11-08'),
(2, 2, 'Fajar', '2026-11-05', '2026-11-12', '2026-11-12'),
(3, 3, 'Sari', '2026-11-10', '2026-11-17', '2026-11-20'),
(4, 4, 'Agus', '2026-11-15', '2026-11-22', '2026-11-21'),
(5, 5, 'Maya', '2026-11-20', '2026-11-27', '2026-11-27'),
(6, 6, 'Dimas', '2026-11-25', '2026-12-02', '2026-12-01'),
(7, 7, 'Putri', '2026-12-01', '2026-12-08', '2026-12-10'),
(8, 8, 'Rizky', '2026-12-05', '2026-12-12', NULL),
(9, 9, 'Nanda', '2026-12-09', '2026-12-16', NULL),
(10, 10, 'Yoga', '2026-12-12', '2026-12-19', NULL);

SELECT * FROM categories;
SELECT * FROM bookshelves;
SELECT * FROM books;
SELECT * FROM librarians;
SELECT * FROM book_loans;