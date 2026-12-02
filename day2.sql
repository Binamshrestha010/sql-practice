use nested
--creating table named students having id as primary key and auto_increment id.
create table students(
id int identity(1,1) primary key,
name varchar(20) not null,
);

--inserting data in students table
insert into students (name)
values ('binam'),('dip');

--show the data availabe in table
select * from students

--add new column in existing table using alter
alter table students add email varchar(25) 
alter table students add phone int

--drop a column of table
alter table students drop column email

--modify a column type
alter table students
alter column student_name varchar(50)

--modify a column name
exec sp_rename
'students.name',
'student_name',
'column';

--structure of the column
exec sp_help 'students'