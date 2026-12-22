INSERT INTO books (id, title, publisher, pages, circulation) VALUES
    (8, 'Редактура текста', 'Абзац', 192, 1300),
    (9, 'Иллюстрация и вёрстка', 'Шрифт', 224, 800),
    (10, 'Издательский процесс', 'Фолиант', 288, 1600),
    (11, 'Цифровая полиграфия', 'Литера', 256, 1000);

SELECT COUNT(*) AS total_books FROM books;
SELECT * FROM books ORDER BY id;

SELECT SUM(circulation) AS total_circulation,
       AVG(pages) AS average_pages,
       MAX(pages) AS max_pages,
       MIN(pages) AS min_pages
FROM books;

SELECT publisher, COUNT(*) AS book_count, SUM(circulation) AS total_circulation
FROM books
GROUP BY publisher
ORDER BY publisher;
