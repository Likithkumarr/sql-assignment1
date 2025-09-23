--assignment2

/*1. Create a Table
Create a table named Students with the following columns and constraints:
StudentID → INT, Primary Key, Identity(1,1)
FirstName → VARCHAR(50), NOT NULL
LastName → VARCHAR(50), NOT NULL
DOB → DATE, NOT NULL
Gender → CHAR(1) CHECK (Gender IN ('M','F'))
Marks → INT CHECK (Marks BETWEEN 0 AND 100)
AdmissionDate → DATETIME DEFAULT GETDATE()
*/

create table Student
(
  studentid int primary key identity(1,1),
  firstName varchar(50) not null,
  lastName varchar(50) not null,
  DOB date not null,
  gender char check(gender in ('m','f')),
  marks int check(marks between 0 and 100),
  admissionDate datetime default getdate()
  )

  select * from student

/*
2. Insert Records
Insert at least 7 records into the table with different names, DOBs, and marks.
*/

  insert into student(firstName,lastName,DOB,gender,marks,admissionDate)
  select 'likith','kumar','2004-03-24','m',95,'2025-06-23' union all
  select 'pawan','kalyan','2003-11-01','m',89,'2025-07-13' union all
  select 'ram','charan','2007-12-09','m',76,'2025-05-21' union all
  select 'anuska','sharma','2006-02-24','f',87,'2025-06-03' union all
  select 'kajal','agarwal','2003-04-12','f',92,'2025-06-17' union all
  select 'sri','leela','2002-06-24','f',79,'2025-06-09' union all
  select 'allu','arjun','2001-04-26','m',47,'2025-07-24' union all
  select 'vaishnav','tej','2000-08-14','m',82,'2025-07-12' union all
  select 'sri','devi','1998-09-19','f',75,'2025-09-03' 

  insert into student values
    ('tamanna','bhatia','2001-09-14','f',75,'2025-09-23')

/*
3. Create a Backup Table
Create a new table Students_Backup and copy all the records from Students into it.
*/

select * into
student_backup
from student

select * from student_backup

--4. Apply Date Functions

  --a. Display students’ age in years using DOB.
    select datediff(year,dob,getdate()) from student

  --b.Extract year and month from AdmissionDate.
    select 
    year(admissionDate) as admissionyear,
    month(admissionDate) as admissionmonth
    from student

  --c.Display students admitted in the last 30 days.
    select * from student 
    where admissionDate>=dateadd(day,-30,getdate())

--5.Apply Aggregate functions
   --a.Find the highest, lowest, and average marks.
     select max(marks) as highestmarks,
     min(marks) as lowestmarks,
     avg(marks) as avgmarks
     from student

   --b.Count the total number of male and female students.
     select gender,count(*) as gcount from student
     group by gender
     --where gender='m'
     --where gender='f'

   --c.Find the number of students born after 2000.
     select count(*) as SBA2000
     from student
     where dob>'2000-01-01'
