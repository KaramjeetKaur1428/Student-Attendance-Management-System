-- Show all attendance records
SELECT * FROM Attendance;

-- Show attendance of a specific student
SELECT s.name, sub.subject_name, a.date, a.status
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
JOIN Subjects sub ON a.subject_id = sub.subject_id
WHERE s.student_id = 1;

-- Count total classes attended by each student
SELECT student_id, COUNT(*) AS present_days
FROM Attendance
WHERE status = 'Present'
GROUP BY student_id;

-- List student names with their attendance count
SELECT s.name, COUNT(a.status) AS total_present
FROM Students s
LEFT JOIN Attendance a ON s.student_id = a.student_id AND a.status='Present'
GROUP BY s.student_id;

-- Subjects-wise attendance
SELECT sub.subject_name, COUNT(*) AS total_classes
FROM Attendance a
JOIN Subjects sub ON a.subject_id=sub.subject_id
GROUP BY sub.subject_id;
