SELECT 
    s.student_id, 
    s.last_name, 
    s.first_name, 
    s.phone, 
    s.address, 
    s.group_number
INTO paid_adult_students
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE s.birth_date < '2006-01-01' AND g.is_paid = TRUE;