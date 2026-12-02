CREATE DATABASE IF NOT EXISTS normalization_demo;
USE normalization_demo;

DROP TABLE IF EXISTS StudentCourse;
DROP TABLE IF EXISTS InstructorCourse;
DROP TABLE IF EXISTS Teaching;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS StudentDepartment;

CREATE TABLE StudentDepartment (
 student_id INT PRIMARY KEY,
 student_name VARCHAR(50),
 department_id INT,
 department_name VARCHAR(50),
 department_office VARCHAR(50)
);

INSERT INTO StudentDepartment VALUES
(101,'Divya',201,'IT','Block C'),
(102,'Karthik',201,'IT','Block C'),
(103,'Meena',202,'MECH','Block D');

CREATE TABLE Teaching (
 student_id INT,
 course_id INT,
 instructor_id INT,
 PRIMARY KEY (student_id, course_id)
);

INSERT INTO Teaching VALUES
(101,30,601),(102,30,601),(101,40,602),(103,40,602);
