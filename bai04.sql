CREATE database bai04;
USE bai04;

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

ALTER TABLE Subject
	add teacherId int;
    
ALTER TABLE Subject
	add FOREIGN KEY(teacherId) REFERENCES Teacher(teacherId)