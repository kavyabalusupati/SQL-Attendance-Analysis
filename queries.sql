-- Create Table
CREATE TABLE students_attendance (
    student_id INTEGER,
    name TEXT,
    class INTEGER,
    attendance_percentage INTEGER
);

-- Insert Data
INSERT INTO students_attendance VALUES
(1, 'Ravi', 10, 85),
(2, 'Sita', 10, 60),
(3, 'Arun', 9, 72),
(4, 'Priya', 9, 40),
(5, 'Kiran', 10, 90);

-- Low Attendance
SELECT name, attendance_percentage
FROM students_attendance
WHERE attendance_percentage < 75;

-- Top Student
SELECT name, attendance_percentage
FROM students_attendance
ORDER BY attendance_percentage DESC
LIMIT 1;

-- Class-wise Average
SELECT class, AVG(attendance_percentage) AS avg_attendance
FROM students_attendance
GROUP BY class;