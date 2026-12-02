USE normalization_demo;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
 department_id INT PRIMARY KEY,
 department_name VARCHAR(50) NOT NULL,
 department_office VARCHAR(50)
);

CREATE TABLE Student (
 student_id INT PRIMARY KEY,
 student_name VARCHAR(50) NOT NULL,
 department_id INT,
 FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

INSERT INTO Department VALUES
(201,'IT','Block C'),(202,'MECH','Block D');

INSERT INTO Student VALUES
(101,'Divya',201),(102,'Karthik',201),(103,'Meena',202);

SELECT s.student_id, s.student_name, d.department_name, d.department_office
FROM Student s
JOIN Department d ON s.department_id = d.department_id;
