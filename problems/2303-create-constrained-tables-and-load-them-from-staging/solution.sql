-- 1. Create students table
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    email VARCHAR NOT NULL UNIQUE,
    full_name VARCHAR NOT NULL,
    year INTEGER NOT NULL CHECK (year BETWEEN 1 AND 4)
);

-- 2. Create enrollments table
CREATE TABLE enrollments (
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_code VARCHAR NOT NULL REFERENCES courses(course_code),
    PRIMARY KEY (student_id, course_code)
);

-- 3. Load initial students
INSERT INTO students (student_id, email, full_name, year)
SELECT student_id, email, full_name, year
FROM students_initial
WHERE student_id IS NOT NULL
  AND email IS NOT NULL
  AND full_name IS NOT NULL
  AND year BETWEEN 1 AND 4;

-- 4. Load update students
INSERT INTO students (student_id, email, full_name, year)
SELECT student_id, email, full_name, year
FROM students_update
WHERE student_id IS NOT NULL
  AND email IS NOT NULL
  AND full_name IS NOT NULL
  AND year BETWEEN 1 AND 4
  AND NOT EXISTS (
      SELECT 1
      FROM students s
      WHERE s.student_id = students_update.student_id
         OR s.email = students_update.email
  );

-- 5. Load valid enrollments
INSERT INTO enrollments (student_id, course_code)
SELECT DISTINCT se.student_id, se.course_code
FROM staging_enrollments se
JOIN students s
    ON se.student_id = s.student_id
JOIN courses c
    ON se.course_code = c.course_code
WHERE se.student_id IS NOT NULL
  AND se.course_code IS NOT NULL;

-- 6. Final report
SELECT
    c.course_code,
    c.title,
    COUNT(e.student_id) AS enrolled
FROM courses c
LEFT JOIN enrollments e
    ON c.course_code = e.course_code
GROUP BY c.course_code, c.title;