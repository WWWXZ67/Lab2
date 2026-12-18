SELECT s.*
FROM students s
JOIN groups g ON s.group_number = g.group_number
WHERE s.birth_date < '2008-01-01' AND g.is_paid = TRUE;