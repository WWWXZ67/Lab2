-- Задание 1
SELECT s.*
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE s.birth_date < '2008-01-01' AND g.is_paid = TRUE;

-- Задание 2
SELECT s.phone
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE g.is_paid = FALSE AND g.course = 1;

-- Задание 3
SELECT s.student_id, s.last_name, s.first_name, s.phone, s.address, s.group_number
INTO paid_adult_students
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE s.birth_date < '2006-01-01' AND g.is_paid = TRUE;

-- Задание 4
INSERT INTO paid_adult_students (student_id, last_name, first_name, phone, address, group_number)
SELECT student_id, last_name, first_name, phone, address, group_number
FROM students
WHERE phone IS NULL;

-- Задание 5
UPDATE paid_adult_students
SET address = 'Московская область, ' || address
WHERE address NOT LIKE 'Москва%' AND address IS NOT NULL;

-- Задание 6
DELETE FROM paid_adult_students
WHERE address IS NULL;

-- Задание 7
SELECT g.course, COUNT(s.student_id) AS student_count
FROM students s
JOIN groups g ON s.group_number = g.group_number
GROUP BY g.course
ORDER BY g.course;