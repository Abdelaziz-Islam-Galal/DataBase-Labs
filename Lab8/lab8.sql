CREATE DATABASE IF NOT EXISTS `Course Registration Processing System`;
USE `Course Registration Processing System`;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    major VARCHAR(100) NOT NULL,
    `level` VARCHAR(100) NOT NULL,
    age INT NOT NULL
);

CREATE TABLE professor (
    prof_id INT PRIMARY KEY,
    prof_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE course (
    course_code VARCHAR(100) PRIMARY KEY,
    `name` VARCHAR(100) NOT NULL
);

CREATE TABLE semester_course (
    course_code VARCHAR(100) NOT NULL,
    `quarter` VARCHAR(100) NOT NULL,
    `year` INT NOT NULL,
    prof_id INT NOT NULL,
    PRIMARY KEY (course_code, `quarter`, `year`),
    FOREIGN KEY (course_code) REFERENCES course(course_code),
    FOREIGN KEY (prof_id) REFERENCES professor(prof_id)
);

CREATE TABLE enrolled (
    student_id INT NOT NULL,
    course_code VARCHAR(100) NOT NULL,
    `quarter` VARCHAR(100) NOT NULL,
    `year` INT NOT NULL,
    enrolled_at DATETIME NOT NULL,
    PRIMARY KEY (student_id, course_code, `quarter`, `year`),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_code, `quarter`, `year`) REFERENCES semester_course(course_code, `quarter`, `year`)
);

-- ---------------------------------------------------------------------------

-- DROP TABLE IF EXISTS department;
-- DROP TABLE IF EXISTS student;
-- DROP TABLE IF EXISTS professor;
-- DROP TABLE IF EXISTS course;
-- DROP TABLE IF EXISTS semester_course;
-- DROP TABLE IF EXISTS enrolled;

-- DELETE FROM department;
-- DELETE FROM student;
-- DELETE FROM professor;
-- DELETE FROM course;
-- DELETE FROM semester_course;
-- DELETE FROM enrolled;

-- ---------------------------------------------------------------------------

-- Q.1
SELECT student.student_name
FROM student
WHERE student.`level` = 'SR'
    AND EXISTS (
        SELECT 1 FROM enrolled JOIN semester_course
            ON semester_course.course_code = enrolled.course_code
                AND semester_course.`quarter` = enrolled.`quarter`
                AND semester_course.`year` = enrolled.`year`
        WHERE enrolled.student_id = student.student_id
            AND semester_course.prof_id = 1
        )
;

-- Q.2
SELECT student.student_name, course.name AS course_name
FROM student
LEFT JOIN enrolled ON enrolled.student_id = student.student_id
LEFT JOIN course ON course.course_code = enrolled.course_code;