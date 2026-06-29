student managment system

Question

Student Course Enrollment Database

The system stores information about students such as their Name, Email, Department, and Phone Number.

Students can enroll in multiple courses like DBMS, Java, PHP, Python, etc.

When a student enrolls in a course, the system records:

Which student enrolled
Course Name
Semester
Enrollment Date
Marks Obtained

The college administration wants to generate reports such as:

List of all students
Courses enrolled by each student
Marks obtained in each course
Students who scored above 80 marks
Total number of courses taken by each student

Since one student can enroll in multiple courses, storing all this information in a single table would create duplicate student records.



Answer
Step 1: Create Student Table
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Department VARCHAR(30),
    Phone VARCHAR(15)
);

Step 2: Create Course Table
CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50)
);

Step 3: Create Enrollment Table
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Semester INT,
    EnrollmentDate DATE,
    Marks INT,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

Insert Sample Data

Student

INSERT INTO Student VALUES
(1,'Rahul','rahul@gmail.com','BCA','9876543210'),
(2,'Priya','priya@gmail.com','BCA','9876543211'),
(3,'Amit','amit@gmail.com','BCA','9876543212');

Course

INSERT INTO Course VALUES
(101,'DBMS'),
(102,'Java'),
(103,'PHP'),
(104,'Python');

Enrollment

INSERT INTO Enrollment VALUES
(1,1,101,3,'2025-01-10',85),
(2,1,102,3,'2025-01-12',75),
(3,2,101,3,'2025-01-15',90),
(4,2,104,3,'2025-01-20',88),
(5,3,103,3,'2025-01-22',70);

SQL Queries

1. List of all students
SELECT * FROM Student;

2. Courses enrolled by each student
SELECT Student.Name, Course.CourseName
FROM Enrollment
JOIN Student ON Enrollment.StudentID = Student.StudentID
JOIN Course ON Enrollment.CourseID = Course.CourseID;

3. Marks obtained in each course
SELECT Student.Name, Course.CourseName, Enrollment.Marks
FROM Enrollment
JOIN Student ON Enrollment.StudentID = Student.StudentID
JOIN Course ON Enrollment.CourseID = Course.CourseID;

4. Students who scored above 80 marks
SELECT Student.Name, Course.CourseName, Enrollment.Marks
FROM Enrollment
JOIN Student ON Enrollment.StudentID = Student.StudentID
JOIN Course ON Enrollment.CourseID = Course.CourseID
WHERE Enrollment.Marks > 80;

5. Total number of courses taken by each student
SELECT Student.Name, COUNT(Enrollment.CourseID) AS TotalCourses
FROM Enrollment
JOIN Student ON Enrollment.StudentID = Student.StudentID
GROUP BY Student.Name;