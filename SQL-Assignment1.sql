--create student table
create table student
(
StudentID int primary key,
name varchar(50) not null,
age int check(age>=17),
DepartmentID int foreign key references Department(DepartmentID)
)

insert into student values
(1,'likith',18,101)
insert into student values(2,'kumar',20,102)
insert into student values(3,'vamsi',23,103)
insert into student values(4,'lavan',32,104)
insert into student values(5,'vinod',36,105)
insert into student values(6,'sai',28,106)
insert into student values(7,'ram',26,111)
insert into student values(8,'charan',24,107)


select * from student


--create department table
create table Department
(
departmentID int primary key,
DepartmentName varchar(50) not null
)

insert into Department values
(101,'computer science'),
(102,'electronics'),
(104,'electrical'),
(105,'civil'),
(106,'mechanical'),
(107,'computer science'),
(108,'civil'),
(109,'computer science'),
(110,'mechanical')

select * from Department where DepartmentName='computer science'

select * from Department


--create courses table
create table Courses
(
CourseID int primary key,
CourseName varchar(50) not null,
DepartmentID int foreign key references Department(departmentID)
)

insert into Courses values
(201,'AI',101),
(202,'Thermodynamics',102),
(203,'Circuits',104),
(204,'Machine Learning',106),
(205,'Dbms',108)


select * from Courses


--Display all students whose age is greater than 20.
select * from student where age>20


--Display all courses of the "Computer Science" department.

select Courses.CourseName from Courses
full join Department 
on Courses.DepartmentID=Department.DepartmentID
where DepartmentName='computer science'


--Display all students who belong to the "Electronics" department.
select * from student
full join Department
on student.DepartmentID=Department.DepartmentID
where DepartmentName='electronics'

--Display students whose age is between 18 and 22.
select * from student where age between 18 and 22


/*INNER JOIN Students with Departments 
(to show student names with their department names).*/

select student.name,Department.DepartmentName from student
inner join Department
on student.DepartmentID=Department.DepartmentID

/*LEFT JOIN Courses with Departments 
(to show all courses, even if some department does not exist).*/

select courses.CourseName,Department.DepartmentName from courses
left join Department
on courses.DepartmentID=Department.DepartmentID

/*RIGHT JOIN Students with Courses
(to show all courses, even if no student has enrolled in them).*/
select student.name,courses.CourseName from student
right join courses
on student.DepartmentID=courses.DepartmentID
