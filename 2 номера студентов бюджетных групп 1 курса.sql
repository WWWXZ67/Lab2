SELECT s.phone
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE g.is_paid = FALSE AND g.course = 1;