USE COLLEGE;

SELECT city,
       SUM(CASE WHEN marks > 80 THEN 1 ELSE 0 END) AS high_scorers
FROM students
GROUP BY city;

SELECT city,
       SUM(CASE WHEN marks > 80 THEN 1 ELSE 0 END) AS high_scorers
FROM students
GROUP BY city
HAVING SUM(CASE WHEN marks > 80 THEN 1 ELSE 0 END) >= 1;

SELECT name, marks,
       CASE
           WHEN marks IS NULL THEN 'Not graded'
           WHEN marks >= 50 THEN 'Pass'
           ELSE 'Fail'
       END AS status
FROM students;


SELECT name,
       COALESCE(marks, 0) AS marks_clean,
       CASE
           WHEN marks >= 90 THEN 'A'
           WHEN marks >= 80 THEN 'B'
           WHEN marks IS NULL THEN 'No marks'
           ELSE 'C'
       END AS grade
FROM students
ORDER BY marks_clean DESC;



