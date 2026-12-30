create database student;
use student;
create table students(
studentid int auto_increment primary key,
nameofstudent varchar(50),
currentyear int);

create table info(
idno int auto_increment primary key,
department varchar(20),
gender varchar(20));

create table cgpa(
regno int auto_increment primary key,
studentid int,
idno int,
cgpa int,
foreign key(studentid) references students(studentid),
foreign key(idno) references info(idno));
show tables
use student;

insert into students(nameofstudent,currentyear)
values 
('Shabarish','1'),
('Shahana','2'),
('Srimathi','2'),
('Srinath','3'),
('Naveen','3'),
('Sugan','4'),
('Yamini','4');

insert into info(department,gender)
values
('CSE','Male'),
('EEE','Female'),
('IT','Female'),
('ECE','Male'),
('EEE','Male'),
('EEE','Male'),
('ECE','Female');

insert into cgpa(regno,studentid,idno,cgpa)
values
('140','1','1','8'),
('241','2','2,','8'),
('243','3','3','7'),
('344','4','4','9'),
('329','5','5','8'),
('448','6','6','7'),
('455','7','7','8');

select * from students;
select * from info;
select * from cgpa;

UPDATE cgpa
SET studentid = 1, idno = 1
WHERE regno = 140;

UPDATE cgpa
SET studentid = 2, idno = 2
WHERE regno = 241;

UPDATE cgpa
SET studentid = 3, idno = 3
WHERE regno = 243;

UPDATE cgpa
SET studentid = 4, idno = 4
WHERE regno = 344;

UPDATE cgpa
SET studentid = 5, idno = 5
WHERE regno = 329;

UPDATE cgpa
SET studentid = 6, idno = 6
WHERE regno = 448;

UPDATE cgpa
SET studentid = 7, idno = 7
WHERE regno = 455;

 select * from cgpa;

select * from students;

SELECT DISTINCT nameofstudent
FROM students;

SELECT studentid, nameofstudent, currentyear
FROM students
ORDER BY studentid;

SELECT nameofstudent, COUNT(*) AS occurrences
FROM students
GROUP BY nameofstudent;

SELECT * FROM cgpa;

SELECT *
FROM students
WHERE studentid NOT IN (
    SELECT MIN(studentid)
    FROM students
    GROUP BY nameofstudent
);
SELECT studentid
FROM students
WHERE studentid NOT IN (
    SELECT id
    FROM (
        SELECT MIN(studentid) AS id
        FROM students
        GROUP BY nameofstudent
    ) AS unique_students
);
DELETE FROM students
WHERE studentid IN (8, 9, 10,11,12,13,14,15,16,17,18,19,20,21,22);
select * from students;
update students
set nameofstudent='Shanarish' where studentid=1;
select * from students;
update students
set nameofstudent='Shabarish' where studentid=1;
select * from students;

