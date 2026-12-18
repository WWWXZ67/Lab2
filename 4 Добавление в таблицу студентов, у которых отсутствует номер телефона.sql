INSERT INTO paid_adult_students (student_id, last_name, first_name, phone, address, group_number)
SELECT student_id, last_name, first_name, phone, address, group_number
FROM students
WHERE phone IS NULL;
