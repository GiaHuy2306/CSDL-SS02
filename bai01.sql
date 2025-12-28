DROP database bai01;
CREATE database bai01;
USE bai01;

CREATE TABLE Class (
    classId INT PRIMARY KEY,
    className VARCHAR(255) NOT NULL,
    schoolYear VARCHAR(255) NOT NULL
);

CREATE TABLE Student (
    studentId INT PRIMARY KEY,
    studentName VARCHAR(255) NOT NULL,
    birthday DATE NOT NULL,
    classId INT NOT NULL,
    FOREIGN KEY (classId)
        REFERENCES Class (classId)
);