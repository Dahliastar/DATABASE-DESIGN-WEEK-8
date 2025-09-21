-- QUESTION 1
CREATE DATABASE university;
USE university;

CREATE TABLE Student(
   studentID VARCHAR(100) PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   email VARCHAR(100) NOT NULL
);

CREATE TABLE Departments(
   departmentID VARCHAR(100) PRIMARY KEY,
   departmentName VARCHAR(200) UNIQUE NOT NULL
);

CREATE TABLE Courses(
   courseID VARCHAR(100) PRIMARY KEY,
   courseName VARCHAR(250) UNIQUE NOT NULL,
   departmentID VARCHAR(100),
   FOREIGN KEY (departmentID) REFERENCES Departments(departmentID)
);

CREATE TABLE Enrollments(
   studentID VARCHAR(100),
   courseID VARCHAR(100),
   enrollmentYear YEAR,
   PRIMARY KEY(studentID, courseID),
   FOREIGN KEY (studentID) REFERENCES Student(studentID),
   FOREIGN KEY (courseID) REFERENCES Courses(courseID)
);

CREATE TABLE Grades(
   studentID VARCHAR(100),
   courseID VARCHAR(100),
   grade VARCHAR(3),
   score INT CHECK (score >= 0 AND score <= 100),
   PRIMARY KEY(studentID, courseID),
   FOREIGN KEY (studentID) REFERENCES Student(studentID),
   FOREIGN KEY (courseID) REFERENCES Courses(courseID)
);

CREATE TABLE Lecturer(
   lecturerID INT PRIMARY KEY AUTO_INCREMENT,
   name VARCHAR(100),
   departmentID VARCHAR(100),
   FOREIGN KEY (departmentID) REFERENCES Departments(departmentID)
);

CREATE TABLE Units(
   unitID VARCHAR(100) PRIMARY KEY,
   unitName VARCHAR(200),
   departmentID VARCHAR(100),
   FOREIGN KEY (departmentID) REFERENCES Departments(departmentID)
);

CREATE TABLE Unit_Lecturer(
   unitID VARCHAR(100),
   lecturerID INT AUTO_INCREMENT,
   PRIMARY KEY(unitID, lecturerID),
   FOREIGN KEY (unitID) REFERENCES Units(unitID),
   FOREIGN KEY (lecturerID) REFERENCES Lecturer(lecturerID)
);

INSERT INTO Student(studentID, name, email) VALUES
("BCOM/156/2022", "Olivia Rodrigo", "olivia@gmail.com"),
("BSIT/176/2023", "Billie Eilish", "billie@gmail.com"),
("BTEE/232/2025", "Rihanna Fenty", "riri@gmail.com");

INSERT INTO Departments(departmentID, departmentName) VALUES
("SoB", "School of Business"),
("SoC", "School of Computing"),
("SoE", "School of Engineering");

INSERT INTO Courses(courseID, courseName, departmentID) VALUES
("BCOM", "Bachelors in Commerce", "SoB"),
("BSIT", "Bachelor of Science in Information Technology", "SoC"),
("BTEE", "Bachelor of Technology in Electrical and Electronic Engineering", "SoE");

INSERT INTO Enrollments(studentID, courseID, enrollmentYear) VALUES
("BCOM/156/2022", "BCOM", 2022),
("BSIT/176/2023", "BSIT", 2023),
("BTEE/232/2025", "BTEE", 2025);

INSERT INTO Grades(studentID, courseID, grade, score) VALUES
("BCOM/156/2022", "BCOM", 'A', 75),
("BSIT/176/2023", "BSIT", 'C', 50),
("BTEE/232/2025", "BTEE", 'B', 67);

INSERT INTO Lecturer(name, departmentID) VALUES
("Ännalise Keating", "SoE"),
("Meredith Grey", "SoB"), 
("Nadia Galna", "SoC");

INSERT INTO Units(unitID, unitName, departmentID) VALUES
("CCI 4101", "Intro to Economics", "SoB"),
("EEE 4250", "Digital Electronics", "SoE"),
("CIT 4302", "Principles of OOP", "SoC");

INSERT INTO Unit_Lecturer(unitID, lecturerID) VALUES
("CCI 4101", 2),
("EEE 4250", 1),
("CIT 4302", 3);

   