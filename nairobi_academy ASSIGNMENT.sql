create schema nairobi_academy;

set search_path = nairobi_academy;

create table students
(student_id INT primary key, 
first_name VARCHAR(50) not null,
last_name VARCHAR(50) not null,
gender varchar(1),
date_of_birth date,
class varchar(50) not null,
city varchar(50) not null);

select* from students;

INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, class, city) 
VALUES 
(2, 'Brian', 'Ochieng', 'M', '2007-07-25', 'Form_4', 'Mombasa'),
(3, 'Cynthia', 'Mutua', 'F', '2008-11-05', 'Form_3', 'Kisumu'),
(4, 'david', 'kamau', 'M', '2007-02-18', 'Form_4', 'Nairobi'),
(5, 'esther', 'akinyi', 'F', '2009-06-30', 'form_2', 'nakuru'),
(6, 'felix', 'otieno', 'M', '2009-09-14', 'form_2', 'eldoret'),
(7, 'grace', 'mwangi', 'F', '2008-01-22', 'form_3', 'nairobi'),
(8, 'hassan', 'abdi', 'M', '2007-04-09', 'form_4', 'mombasa'),
(9, 'ivy', 'chebet', 'F', '2009-12-01', 'form_2', 'nakuru'),
(10, 'james', 'kariuki', 'M', '2008-08-17', 'form_2', 'nairobi');

create table subjects
(subject_id INT primary key, 
subject_name varchar(50) not null unique,
department varchar(50),
teacher_name varchar(50),
credits int );



INSERT INTO subjects (subject_id, subject_name, department, teacher_name, credits)
VALUES
(1, 'mathematics', 'sciences', 'mr.njoroge', 4),
(2, 'english', 'languages', 'ms.adhiambo', 3),
(3, 'biology', 'sciences', 'ms.otieno', 4),
(4, 'history', 'humanities', 'mr.waweru', 3),
(5, 'kiswahili', 'languages', 'ms.nduta', 3),
(6, 'physics', 'sciences', 'mr.kamande', 4),
(7, 'geography', 'humanities', 'mr.kamande', 4),
(8, 'chemistry', 'sciences', 'ms.muthoni', 4),
(9, 'computer studies', 'sciences', 'mr.oduya', 3),   
(10, 'business studies', 'humanities', 'ms.wangari', 3);

select* from subjects; 

create table exam_results 
(result_id INT primary key,
student_id INT not null,
subject_id INT not null,
marks INT not null,
exam_date date,
grade varchar(2));

select* from exam_results;

INSERT INTO exam_results (result_id, student_id, subject_id, marks, exam_date, grade)
VALUES
(1, 1, 1, 78, '2024-03-15', 'B'),
(2, 1, 2, 85, '2024-03-16', 'A'),
(3, 2, 1, 92, '2024-03-15', 'A'),
(4, 2, 3, 55, '2024-03-17', 'C'),
(5, 3, 2, 49, '2024-03-16', 'D'),
(6, 3, 4, 71, '2024-03-18', 'B'),
(7, 4, 1, 88, '2024-03-15', 'A'),
(8, 4, 6, 63, '2024-03-19', 'C'),
(9, 5, 5, 39, '2024-03-20', 'F'),
(10, 6, 9, 95, '2024-03-21', 'A');

select* from exam_results;

alter table STUDENTS 
add column phone_number varchar(20);

alter table subjects 
rename column credits to credits_hours;

alter table students 
drop column phone_number;

update students 
set city ='Nairobi'
where student_id = 5;

update exam_results
set marks = 59
where result_id =5;

delete from exam_results 
where result_id = 9;

select* from exam_results;


select* from students 
where class = 'form_4';

select* from SUBJECTS;

select subject_name from subjects 
where department ='sciences';

select* from exam_results
where marks >= 70;

select* from students
where gender = 'F';

select* from students 
where class ='form_2' and city = 'nairobi';

select* from students 
where class ='form_2' or  class = 'form_4';

select* from exam_results
where marks between 50 and 80;

select* from exam_results 
where exam_date between '2024-03-15' and '2024-03-18';

SELECT * FROM students 
WHERE city IN ('nairobi', 'mombasa', 'kisumu');

SELECT * FROM students 
WHERE class not IN ('form_2', 'form_3');

SELECT * FROM students
where first_name like 'A%' or first_name like 'E%';

CREATE VIEW students_AE AS
SELECT * FROM students WHERE first_name LIKE 'A%' OR first_name LIKE 'E%';

select* from subjects;

SELECT subject_name
FROM subjects
WHERE subject_name LIKE '_studies';

SELECT COUNT(*) AS form_three
FROM students
WHERE class = 'form_3';

select count(*) as high_results
from exam_results 
where marks >=70;

SELECT 
    marks,
    CASE 
        WHEN marks >= 80 THEN 'Distinction'
        WHEN marks >= 60 THEN 'Merit'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS Performance
FROM exam_results;

SELECT class,
    CASE 
        WHEN class = 'form_3' OR class = 'form_4' THEN 'senior'
        ELSE 'junior'
    END AS student_level
FROM students;
 








