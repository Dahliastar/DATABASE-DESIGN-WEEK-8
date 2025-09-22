# University Database Management System

A comprehensive MySQL database system designed to manage university operations including student enrollment, course management, faculty assignments, and academic records.

## 📋 Table of Contents

- [Overview](#overview)
- [Database Schema](#database-schema)
- [Installation](#installation)
- [Usage](#usage)
- [Sample Data](#sample-data)
- [Database Structure](#database-structure)
- [Common Queries](#common-queries)
- [Contributing](#contributing)

## 🎯 Overview

This database system provides a foundation for managing:
- Student information and enrollment records
- Department and course catalog management
- Faculty assignments and unit teaching
- Academic grading and performance tracking

## 📊 Database Schema

The database consists of 8 interconnected tables:

### Core Tables
- **Student**: Student personal information
- **Departments**: Academic departments/schools
- **Courses**: Degree programs offered
- **Lecturer**: Faculty member information
- **Units**: Individual course units/subjects

### Relationship Tables
- **Enrollments**: Student-Course enrollment records
- **Grades**: Academic performance records
- **Unit_Lecturer**: Faculty teaching assignments

## 🚀 Installation

### Prerequisites
- MySQL Server 5.7 or higher
- MySQL client or GUI tool (phpMyAdmin, MySQL Workbench, etc.)

### Setup Instructions

1. **Clone or download the SQL file**
2. **Connect to your MySQL server**
3. **Execute the SQL script:**

```sql
-- Run the entire script to create database, tables, and insert sample data
SOURCE university_database.sql;
```

Or execute step by step:

```bash
mysql -u username -p < university_database.sql
```

## 💻 Usage

### Creating the Database
The script automatically creates the `university` database and switches to it.

### Sample Queries

**View all students with their courses:**
```sql
SELECT s.name, s.email, c.courseName 
FROM Student s 
JOIN Enrollments e ON s.studentID = e.studentID
JOIN Courses c ON e.courseID = c.courseID;
```

**Get grades for all students:**
```sql
SELECT s.name, c.courseName, g.grade, g.score
FROM Student s
JOIN Grades g ON s.studentID = g.studentID
JOIN Courses c ON g.courseID = c.courseID;
```

**Find lecturers and their assigned units:**
```sql
SELECT l.name AS lecturer_name, u.unitName, d.departmentName
FROM Lecturer l
JOIN Unit_Lecturer ul ON l.lecturerID = ul.lecturerID
JOIN Units u ON ul.unitID = u.unitID
JOIN Departments d ON l.departmentID = d.departmentID;
```

## 📁 Sample Data

### Students
- **Olivia Rodrigo** (BCOM/156/2022) - Commerce Student
- **Billie Eilish** (BSIT/176/2023) - IT Student  
- **Rihanna Fenty** (BTEE/232/2025) - Engineering Student

### Departments
- **SoB**: School of Business
- **SoC**: School of Computing
- **SoE**: School of Engineering

### Lecturers
- **Ännalise Keating** (Engineering)
- **Meredith Grey** (Business)
- **Nadia Galna** (Computing)

## 🏗️ Database Structure

```
Student (1) -----> (M) Enrollments (M) <----- (1) Courses
   |                                              |
   |                                              |
   v                                              v
Grades                                     Departments
                                                 |
                                                 v
                                            Lecturer (1) -----> (M) Unit_Lecturer (M) <----- (1) Units
```

### Key Relationships
- Students can enroll in multiple courses (Many-to-Many via Enrollments)
- Students have grades for their enrolled courses (One-to-Many)
- Courses belong to departments (Many-to-One)
- Lecturers are assigned to departments (Many-to-One)
- Lecturers can teach multiple units (Many-to-Many via Unit_Lecturer)
- Units belong to departments (Many-to-One)

## ⚙️ Technical Details

### Constraints & Features
- **Primary Keys**: All tables have appropriate primary keys
- **Foreign Keys**: Referential integrity maintained across all relationships
- **Check Constraints**: Score validation (0-100 range)
- **Unique Constraints**: Department names and course names are unique
- **Auto Increment**: Lecturer IDs are automatically generated

### Data Types
- **VARCHAR**: Used for IDs, names, and text fields
- **YEAR**: For enrollment years
- **INT**: For numeric scores and lecturer IDs
- **CHECK**: Score validation constraints

## 🔍 Common Queries

### Administrative Queries

**Count students per department:**
```sql
SELECT d.departmentName, COUNT(DISTINCT e.studentID) as student_count
FROM Departments d
JOIN Courses c ON d.departmentID = c.departmentID
JOIN Enrollments e ON c.courseID = e.courseID
GROUP BY d.departmentID;
```

**Average scores by course:**
```sql
SELECT c.courseName, AVG(g.score) as average_score
FROM Courses c
JOIN Grades g ON c.courseID = g.courseID
GROUP BY c.courseID;
```

**Students enrolled in specific year:**
```sql
SELECT s.name, c.courseName 
FROM Student s
JOIN Enrollments e ON s.studentID = e.studentID
JOIN Courses c ON e.courseID = c.courseID
WHERE e.enrollmentYear = 2023;
```

## 🤝 Contributing

To extend this database system:

1. **Adding new tables**: Follow the existing naming conventions
2. **Maintaining relationships**: Ensure foreign key constraints are properly defined
3. **Data validation**: Add appropriate CHECK constraints for data integrity
4. **Indexing**: Consider adding indexes for frequently queried columns

### Suggested Enhancements
- Add semester/term tables for more granular enrollment tracking
- Include fee management tables
- Add attendance tracking
- Implement user roles and permissions
- Add course prerequisites functionality

## 📝 Notes

- Student IDs follow format: `COURSE/NUMBER/YEAR`
- Grade system uses both letter grades (A, B, C) and numeric scores (0-100)
- The system supports multiple departments with various courses and units
- Lecturer assignments are flexible through the Unit_Lecturer junction table

---

**Database Version**: 1.0  
**Last Updated**: September 2025  
**Compatibility**: MySQL 5.7+
