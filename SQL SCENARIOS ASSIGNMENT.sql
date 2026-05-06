------------------------------------------SCENARIO1----------------------------------------------
#UNIVERSITY STUDENT_SYSTEM
Create table Student(
Student_id int primary key,
Email varchar(30) unique,
name varchar(20),
age int 
)
select *from Student;
insert into Student(Student_id,Email,name,age)Values
(1,'sabadar510@gmail.com','saba',24),
(2,'rabiadar10@gmail.com','rabia',24),
(3,'ayeshadar510@gmail.com','ayesha',34),
(4,'bilaldar510@gmail.com','bilal',45),
(5,'hassandar@gmail.com','hassan',29)
select *from Student where(age>20)

---------------------------------------SCENARIO2----------------------------------------------
#COURSE MANAGEMENT
create table courses(
course_id int primary key,
course_name varchar(20) unique
)
insert into courses(course_id,course_name)values
(1,'IT'),
(2,'cs'),
(3,'Data science'),
(4,'AI'),
(5,'NLP')
select *from courses
select *from courses limit 2

----------------------------------------SCENARIO3----------------------------------------------
#STUDENT ENROLLMENT_SYSTEM
Create table Enrollments(
enroll_id int primary key,
Student_id int,
course_id int,
foreign key(Student_id) references Student(Student_id),
foreign key(course_id) references courses(course_id)
);
insert into Enrollments(enroll_id,Student_id,course_id)values
(101,1,1),
(102,2,2),
(103,3,3),
(104,4,4),
(105,5,5)
select *from Enrollments;
select enroll_id, course_id from Enrollments where Student_id=1;

--------------------------------------------SCENARIO4------------------------------------------
#UNIQUE_EMAIL VALIDATION

insert into student(Student_id,Email,name,age)values(2,'rabidar10@gmail.com','rabia',24)
------------ERROR: duplicate key value violates unique constraint "student_pkey"
Key (student_id)=(2) already exists.------------------

-------------------------------------------SCENARIO5-------------------------------------------
#ATTENDANCE TRACKING

Create table Attendence(
attendence_id int primary key,
Student_id int,
date DATE,

foreign key(Student_id) references Student(Student_id)
);
insert into Attendence(attendence_id,Student_id,date)values
(1,1,'2026-05-04'),
(2,2,'2026-05-05'),
(3,3,'2026-05-06'),
(4,4,'2026-05-07'),
(5,5,'2026-05-08')
select *from Attendence
select distinct Student_id from Attendence;

--------------------------------------SCENARIO6------------------------------------------------
#STUDENT COUNT_REPORT

select count(*) As total_Students from Student;

------------------------------------------SCENARIO7----------------------------------------------
#FILTER_STUDENTS

select Student_id, name, age from Student where age >18 And name like 's%';

------------------------------------------SCENARIO9-----------------------------------------------
#TOP STUDENTS_LIST

select Student_id, name, age, email from Student order by age limit 3;

--------------------------------------------SCENARIO10-----------------------------------------
#COURSE POPULARITY ANALYSIS

select course_id, count(Student_id) As student_count from Enrollments group by course_id order by 
student_count desc ;