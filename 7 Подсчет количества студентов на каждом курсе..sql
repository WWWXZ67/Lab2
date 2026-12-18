SELECT g.course, COUNT(s.student_id) AS student_count
FROM students s
JOIN groups g ON s.group_number = g.group_number
GROUP BY g.course
ORDER BY g.course;