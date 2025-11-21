create database Training_management;
use Training_management;
create table course(
course_id varchar(10) primary key,
course_name varchar(100),
category varchar(100),
start_date date,
end_date date,
fee float
);
create table student(
student_id varchar(10) primary key,
student_full_name varchar(150) not null,
student_email varchar(255) unique,
student_phone varchar(15) unique,
student_dob date,
gender enum('Male', 'Female', 'Other')
);
create table enrollment(
enrollment_id int primary key auto_increment,
student_id varchar(10),
course_id varchar(10),
foreign key(student_id) references student(student_id),
foreign key (course_id) references course(course_id),
enroll_date date,
enrollment_status enum('Confirmed', 'Cancelled', 'Pending'),
slot_count int not null default(1)
);
create table payment(
payment_id int auto_increment primary key,
enrollment_id int,
foreign key(enrollment_id) references enrollment(enrollment_id),
payment_method enum('Credit Card', 'Bank Transfer', 'Cash'),
payment_amount float,
payment_date date,
payment_status enum('Success','Failed', 'Pending')
);
insert into course
values ('V001', 'toan 1', 'toan cao cap', '2025-08-31', '2025-12-31', 10000000),
('V002', 'toan 2', 'toan ca cap', '2025-08-31', '2025-12-31', 10000000),
('V003', 'toan 3', 'toan co ban', '2025-08-31', '2025-12-31', 90000000),
('V004', 'toan 4', 'toan co ban', '2025-08-31', '2025-12-31', 90000000),
('V005', 'toan 5', 'toan mat goc', '2025-08-31', '2025-12-31', 15000000);
insert into student
values ('P001', 'nguyen hoang bach', 'nguyenhoangbach@gmail.com', '0834827901', '2007-01-01', 'male'),
('P002', 'nguyen hoang anh', 'nguyenhoanganh@gmail.com', '0834827902', '2007-01-02', 'female'),
('P003', 'nguyen hoang linh', 'nguyenhoanglinh@gmail.com', '0834827903', '2007-01-03', 'female'),
('P004', 'nguyen hoang duong', 'nguyenhoangduong@gmail.com', '0834827904', '2007-01-04', 'male'),
('P005', 'nguyen hoang ha', 'nguyenhoangha@gmail.com', '0834827905', '2007-01-05', 'female');
insert into enrollment (enrollment_id, student_id, course_id, enroll_date, enrollment_status, slot_count)
values ('01', 'P001', 'V001', '2025-01-01', 'confirmed', '1'),
('02', 'P002', 'V002', '2025-01-02', 'cancelled', '1'),
('03', 'P003', 'V003', '2025-01-03', 'pending', '1'),
('04', 'P004', 'V004', '2025-01-04', 'confirmed', '1'),
('05', 'P005', 'V005', '2025-01-05', 'pending', '1');
insert into payment (payment_id, enrollment_id, payment_method, payment_amount, payment_date, payment_status)
values  ('001', '01', 'cash', '50000000', '2025-01-20', 'failed'),
('002', '02', 'cash', '50000000', '2025-01-21', 'success'),
('003', '03', 'cash', '50000000', '2025-01-22', 'pending'),
('004', '04', 'cash', '50000000', '2025-01-23', 'success'),
('005', '05', 'cash', '50000000', '2025-01-24', 'success');
update payment
set payment_status = 'success'
where payment_amount>0 and payment_method = 'Credit Card';
update payment
set payment_status = 'pending'
where payment_method = 'bank transfer' and payment_amount<100 ;
update payment
set payment_status = 'pending'
where payment_date < current_date();
delete from payment
where payment_status = 'pending' and payment_method = 'cash';
select student_id, student_full_name, student_dob, student_email, gender
from student
order by student_full_name asc
limit 5;
select course_id, course_name, category
from course
order by fee desc;
select s.student_id, s.student_full_name, e.course_id, e.enrollment_status
from student s
join enrollment e on e.student_id = s.student_id
where enrollment_status = 'Cancelled';
select e.course_id, e.student_id, c.course_name, e.slot_count
from enrollment e
join course c on e.course_id = c.course_id
where e.enrollment_status = 'confirmed' 
order by e.slot_count DESC; 
select e.course_id, s.student_full_name, c.course_name, e.slot_count
from enrollment e
join student s on e.student_id = s.student_id
join course c on e.course_id = c.course_id
where e.slot_count between 2 and 3
order by s.student_full_name;
select e.student_id, s.student_full_name, e.slot_count, p.payment_method
from student s
join enrollment e on s.student_id = e.student_id
join payment p on e.enrollment_id = p.enrollment_id
where e.slot_count>=2 
and p.payment_method = 'pending';
select s.student_id, s.student_full_name, p.payment_amount, p.payment_status
from student s
join enrollment e on s.student_id = e.student_id
join payment p on e.enrollment_id = p.enrollment_id
where p.payment_status = 'success';


 



 