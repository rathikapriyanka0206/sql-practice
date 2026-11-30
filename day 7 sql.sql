use college;


SELECT COALESCE(city, 'No city') AS city_name,
       COUNT(*) AS total_students,
       COUNT(marks) AS with_marks,
       SUM(CASE WHEN marks IS NULL THEN 1 ELSE 0 END) AS missing_marks,
       ROUND(AVG(marks), 1) AS avg_marks
FROM students
GROUP BY city;


SELECT city,
       SUM(CASE WHEN marks >= 90 THEN 1 ELSE 0 END) AS distinction,
       SUM(CASE WHEN marks >= 80 AND marks < 90 THEN 1 ELSE 0 END) AS good,
       SUM(CASE WHEN marks < 80 THEN 1 ELSE 0 END) AS low
FROM students
WHERE city IS NOT NULL
GROUP BY city;

SELECT COUNT(*) AS total_students,
       SUM(CASE WHEN marks >= 50 THEN 1 ELSE 0 END) AS passed,
       SUM(CASE WHEN marks IS NULL THEN 1 ELSE 0 END) AS not_graded,
       MAX(marks) AS highest,
       MIN(marks) AS lowest,
       ROUND(AVG(marks), 2) AS average
FROM students;
