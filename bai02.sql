CREATE database bai02;
USE bai02;

CREATE TABLE Student (
	studentId int PRIMARY KEY,
    studentName varchar(255) NOT NULL
);

CREATE TABLE Subject (
	subjectId int PRIMARY KEY,
    subjectName varchar(255) NOT NULL,
    credits int CHECK (credits > 0)
);