-- students_db.sql
-- Creates database tables + inserts sample data + required queries

PRAGMA foreign_keys = ON;

-- Drop tables if they already exist (so you can re-run the file)
DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS registered_courses;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS course;

-- 1) Tables
CREATE TABLE student (
  id   INTEGER PRIMARY KEY,
  name TEXT    NOT NULL,
  age  INTEGER NOT NULL CHECK (age > 0)
);

CREATE TABLE course (
  id    INTEGER PRIMARY KEY,
  title TEXT NOT NULL
);

CREATE TABLE registered_courses (
  student_id INTEGER NOT NULL,
  course_id  INTEGER NOT NULL,
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES student(id),
  FOREIGN KEY (course_id)  REFERENCES course(id)
);

CREATE TABLE grades (
  student_id INTEGER NOT NULL,
  course_id  INTEGER NOT NULL,
  grade      REAL    NOT NULL CHECK (grade >= 0 AND grade <= 100),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES student(id),
  FOREIGN KEY (course_id)  REFERENCES course(id)
);

-- 2) Sample data (>= 3 students, 3 courses, some grades)
INSERT INTO student (id, name, age) VALUES
  (1, 'Ali',  19),
  (2, 'Maya', 20),
  (3, 'Omar', 18);

INSERT INTO course (id, title) VALUES
  (101, 'Databases'),
  (102, 'Networks'),
  (103, 'Signals');

INSERT INTO registered_courses (student_id, course_id) VALUES
  (1, 101), (1, 102),
  (2, 101), (2, 103),
  (3, 102), (3, 103);

INSERT INTO grades (student_id, course_id, grade) VALUES
  (1, 101, 88),
  (1, 102, 94),
  (2, 101, 76),
  (2, 103, 91),
  (3, 102, 67),
  (3, 103, 72);

-- 3) Queries

-- Q1) Maximum grade each student obtained + corresponding course + student ID
SELECT g.student_id,
       g.course_id,
       c.title AS course_title,
       g.grade AS max_grade
FROM grades g
JOIN course c ON c.id = g.course_id
JOIN (
  SELECT student_id, MAX(grade) AS max_grade
  FROM grades
  GROUP BY student_id
) mx
  ON mx.student_id = g.student_id AND mx.max_grade = g.grade
ORDER BY g.student_id;

-- Q2) Average grade of each student
SELECT student_id,
       AVG(grade) AS avg_grade
FROM grades
GROUP BY student_id
ORDER BY student_id;
