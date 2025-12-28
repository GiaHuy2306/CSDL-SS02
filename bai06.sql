create database bai06;
use bai06;

CREATE TABLE Student (
	studentId int PRIMARY KEY,
    studentName varchar(255) NOT NULL
);

CREATE TABLE Teacher (
	teacherId int PRIMARY KEY,
    teacherName varchar(255) NOT NULL,
    email varchar(255) UNIQUE
);

CREATE TABLE Subject (
	subjectId int PRIMARY KEY,
    subjectName varchar(255) NOT NULL,
    credits int CHECK (credits > 0)
);

CREATE TABLE Class (
    classId INT PRIMARY KEY,
    className VARCHAR(255) NOT NULL,
    schoolYear VARCHAR(255) NOT NULL,
    teacherId int,
    subjectId int,
    
    primary key (subjectId, teacherId),
    foreign key(teacherId) references Teacher(teacherId),
    foreign key(subjectId) references Subject(subjectId)
);

CREATE TABLE Enrollment (
	studentId int NOT NULL,
    subjectId int NOT NULL,
	
    PRIMARY KEY(studentId, subjectId),
    
    FOREIGN KEY(studentId) REFERENCES Student(studentId),
    FOREIGN KEY(subjectId) REFERENCES Subject(subjectId)
);

CREATE TABLE Scrore (
	studentId int,
    subjectId int,
    processScore DECIMAL(4,2) CHECK (processScore >= 0 AND processScore <=10),
    finalScore DECIMAL(4,2) CHECK (finalScore >= 0 AND finalScore <=10),
    
    PRIMARY KEY (studentId, subjectId),
    
    FOREIGN KEY (studentId) REFERENCES Student(studentId),
    FOREIGN KEY (subjectId) REFERENCES Subject(subjectId)
);