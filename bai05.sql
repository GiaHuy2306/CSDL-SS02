CREATE database bai05;
USE bai05;

CREATE TABLE Student (
	studentId int PRIMARY KEY,
    studentName varchar(255) NOT NULL
);

CREATE TABLE Subject (
	subjectId int PRIMARY KEY,
    subjectName varchar(255) NOT NULL,
    credits int CHECK (credits > 0)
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

