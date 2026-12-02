USE normalization_demo;
DROP TABLE IF EXISTS StudentCourse;
DROP TABLE IF EXISTS InstructorCourse;

CREATE TABLE InstructorCourse (
 instructor_id INT PRIMARY KEY,
 course_id INT NOT NULL
);

CREATE TABLE StudentCourse (
 student_id INT,
 instructor_id INT,
 PRIMARY KEY (student_id, instructor_id),
 FOREIGN KEY (instructor_id) REFERENCES InstructorCourse(instructor_id)
);

INSERT INTO InstructorCourse VALUES (601,30),(602,40);
INSERT INTO StudentCourse VALUES
(101,601),(102,601),(101,602),(103,602);

SELECT sc.student_id, ic.course_id, sc.instructor_id
FROM StudentCourse sc
JOIN InstructorCourse ic ON sc.instructor_id = ic.instructor_id;
