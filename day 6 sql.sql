-- Day 6: HAVING, GROUP BY and SUM(CASE WHEN)
-- Database: college
-- Table: students

USE college;
SELECT * FROM students;
SELECT SUM(CASE WHEN city = 'Madurai' THEN 1 ELSE 0 END) AS madurai_count
FROM students;

SELECT city,
    SUM(CASE WHEN marks IS NULL THEN 1 ELSE 0 END) AS missing_count
FROM students
GROUP BY city;

SELECT city,
    SUM(CASE WHEN name LIKE 'S%' THEN 1 ELSE 0 END) AS s_names
FROM students
GROUP BY city;

SELECT city,
    SUM(CASE WHEN marks < 80 THEN 1 ELSE 0 END) AS low_scorers
FROM students
GROUP BY city
HAVING SUM(CASE WHEN marks < 80 THEN 1 ELSE 0 END) >= 1;