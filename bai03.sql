CREATE database bai03;
USE bai03;

CREATE TABLE Student (
	studentId int PRIMARY KEY,
    studentName varchar(255) NOT NULL
);

CREATE TABLE Subject (
	subjectId int PRIMARY KEY,
    subjectName varchar(255) NOT NULL,
    credits int CHECK (credits > 0)
);

CREATE TABLE Enrollment (
	studentId int NOT NULL,
    subjectId int NOT NULL,
	
    PRIMARY KEY(studentId, subjectId),
    
    FOREIGN KEY(studentId) REFERENCES Student(studentId),
    FOREIGN KEY(subjectId) REFERENCES Subject(subjectId)
);