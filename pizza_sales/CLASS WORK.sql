
CREATE DATABASE grass_internship;
USE grass_internship;

CREATE TABLE Student
(S_ID INT,S_Name CHAR(30),
Class INT);

DESCRIBE Student;
DESC student;
    
Alter TABLE student ADD COLUMN (College_Name VARCHAR(30), Mob_No INT);

ALTER TABLE student CHANGE COLUMN Class Year_Sem INT;

ALTER TABLE student DROP COLUMN Mob_No;

ALTER TABLE student MODIFY COLUMN Year_Sem VARCHAR(10);

DROP TABLE student;

DROP DATABASE grass_internship;

CREATE DATABASE GI;
 
USE GI;
 
CREATE TABLE student
 (S_ID INT,S_Name VARCHAR(20),
 College_Name VARCHAR(20),
 Gender CHAR);


INSERT INTO student VALUES(101,"Sunil","SGI","M");

INSERT INTO student VALUES
 (102,"Ishika","RTU","F"),
 (103,"Tanuj","GIT","M"),
 (104,"Sristi","","F");


SELECT * FROM student;

INSERT INTO student(S_ID,S_Name,gender)
VALUES(105,"Kashish","M");

SET SQL_SAFE_UPDATES = 0;


UPDATE student SET
 College_Name="CPU" WHERE S_ID=104;


UPDATE student SET
 College_Name="PU" WHERE College_Name="Null";


UPDATE student SET 
College_Name="PU" WHERE College_Name IS NULL;


DELETE FROM student
 WHERE College_Name="RTU";




