CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    publisher TEXT NOT NULL,
    pages INTEGER NOT NULL,
    circulation INTEGER NOT NULL
);

INSERT INTO books (id, title, publisher, pages, circulation) VALUES
    (1, 'Основы типографики', 'Шрифт', 176, 1200),
    (2, 'История печати', 'Литера', 240, 1800),
    (3, 'Дизайн книги', 'Абзац', 208, 900),
    (4, 'Бумага и краска', 'Печатный дом', 144, 1500),
    (5, 'Редакторская практика', 'Фолиант', 320, 400),
    (6, 'Технология переплёта', 'Книжная мастерская', 96, 2000);

SELECT * FROM books;

SELECT id, title, publisher, pages, circulation FROM books;

SELECT * FROM books ORDER BY pages ASC;
SELECT * FROM books ORDER BY pages DESC;

SELECT * FROM books WHERE pages >= 200;

SELECT * FROM books WHERE pages >= 200 AND circulation >= 1000;

INSERT INTO books (id, title, publisher, pages, circulation)
VALUES (7, 'Цветная печать', 'Цветографика', 260, 1100);
SELECT * FROM books WHERE id = 7;

UPDATE books SET publisher = 'Литера' WHERE id = 4;
SELECT * FROM books WHERE publisher = 'Литера';

SELECT COUNT(DISTINCT publisher) AS unique_publishers FROM books;
SELECT COUNT(*) AS litera_count FROM books WHERE publisher = 'Литера';

SELECT COUNT(*) AS count_before FROM books;
DELETE FROM books WHERE id = 7;
SELECT COUNT(*) AS count_after FROM books;
