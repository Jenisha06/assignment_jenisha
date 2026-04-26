CREATE TABLE Students (
    student_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER,
    class VARCHAR(50),
    gender VARCHAR(10),
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Teachers (
    teacher_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER,
    gender VARCHAR(10),
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Courses (
    course_id INTEGER PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE TeacherCourses (
    tc_id INTEGER PRIMARY KEY,
    teacher_id INTEGER,
    course_id INTEGER,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    enrolled_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Tests (
    test_id INTEGER PRIMARY KEY,
    course_id INTEGER,
    test_date VARCHAR(50),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Results (
    result_id INTEGER PRIMARY KEY,
    test_id INTEGER,
    student_id INTEGER,
    marks INTEGER,
    FOREIGN KEY (test_id) REFERENCES Tests(test_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, name, age, class, gender) VALUES
(1, 'Aisha', 20, 'BCA', 'Female'),
(2, 'Rahul', 21, 'BCA', 'Male'),
(3, 'Zara', 19, 'BBA', 'Female'),
(4, 'Arjun', 22, 'BCom', 'Male'),
(5, 'Fatima', 20, 'BCA', 'Female'),
(6, 'Kiran', 23, 'BSc', 'Male'),
(7, 'Neha', 21, 'BBA', 'Female'),
(8, 'Imran', 24, 'BCom', 'Male'),
(9, 'Sneha', 22, 'BSc', 'Female'),
(10, 'Vikram', 23, 'BCA', 'Male');

INSERT INTO Teachers (teacher_id, name, age, gender) VALUES
(1, 'Mr. Sharma', 40, 'Male'),
(2, 'Ms. Priya', 35, 'Female'),
(3, 'Dr. Khan', 45, 'Male'),
(4, 'Mrs. Iyer', 38, 'Female'),
(5, 'Mr. Reddy', 42, 'Male'),
(6, 'Ms. Anita', 33, 'Female'),
(7, 'Mr. Verma', 39, 'Male'),
(8, 'Ms. Nisha', 36, 'Female'),
(9, 'Dr. Singh', 48, 'Male'),
(10, 'Mrs. Das', 41, 'Female');

INSERT INTO Courses (course_id, course_name) VALUES
(1, 'Database Management'),
(2, 'Operating Systems'),
(3, 'Data Structures'),
(4, 'Computer Networks'),
(5, 'Software Engineering'),
(6, 'Machine Learning'),
(7, 'Artificial Intelligence'),
(8, 'Web Development'),
(9, 'Cyber Security'),
(10, 'Cloud Computing');

INSERT INTO TeacherCourses (tc_id, teacher_id, course_id) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,6,6),
(7,7,7),
(8,8,8),
(9,9,9),
(10,10,10);

INSERT INTO Enrollments (enrollment_id, student_id, course_id) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,6,6),
(7,7,7),
(8,8,8),
(9,9,9),
(10,10,10);

INSERT INTO Tests (test_id, course_id, test_date) VALUES
(1,1,'2024-01-10'),
(2,2,'2024-01-12'),
(3,3,'2024-01-14'),
(4,4,'2024-01-16'),
(5,5,'2024-01-18'),
(6,6,'2024-01-20'),
(7,7,'2024-01-22'),
(8,8,'2024-01-24'),
(9,9,'2024-01-26'),
(10,10,'2024-01-28');

INSERT INTO Results (result_id, test_id, student_id, marks) VALUES
(1,1,1,85),
(2,2,2,78),
(3,3,3,90),
(4,4,4,70),
(5,5,5,88),
(6,6,6,76),
(7,7,7,92),
(8,8,8,69),
(9,9,9,81),
(10,10,10,87);

SELECT Students.name AS student_name, Courses.course_name
FROM Enrollments
JOIN Students ON Enrollments.student_id = Students.student_id
JOIN Courses ON Enrollments.course_id = Courses.course_id;

SELECT Students.name AS student_name, Courses.course_name, Results.marks
FROM Results
JOIN Students ON Results.student_id = Students.student_id
JOIN Tests ON Results.test_id = Tests.test_id
JOIN Courses ON Tests.course_id = Courses.course_id;

SELECT COUNT(*) AS total_students FROM Students;

SELECT SUM(marks) AS total_marks
FROM Results;

SELECT * FROM Students
WHERE age > 21;