CREATE DATABASE IF NOT EXISTS StudentManagement;
USE StudentManagement;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL CHECK (credit > 0)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2) DEFAULT 0,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Nguyen Van A', 'a@gmail.com', '0901111111'),
(2, 'Tran Thi B', 'b@gmail.com', '0902222222'),
(3, 'Le Van C', 'c@gmail.com', '0903333333'),
(4, 'Pham Thi D', 'd@gmail.com', '0904444444'),
(5, 'Hoang Van E', 'e@gmail.com', '0905555555');

INSERT INTO Course VALUES
(101, 'Database Fundamentals', 3),
(102, 'Web Programming', 4),
(103, 'Data Structures', 3),
(104, 'Operating Systems', 4),
(105, 'Software Engineering', 3);

INSERT INTO Enrollment VALUES
(1, 101, 8.5),
(2, 103, 7.0),
(3, 102, 6.5),
(4, 104, 9.0),
(5, 105, 8.0);

UPDATE Enrollment SET grade = 9.0 WHERE student_id = 2 AND course_id = 3;

SELECT full_name , email , phone from Student;

DELETE FROM Course WHERE course_id = 101;