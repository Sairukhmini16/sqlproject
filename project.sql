-- CREATE TABLE student(
--     student_id INT PRIMARY KEY,
--     full_name VARCHAR(100),
--     email VARCHAR(100),
--     phone VARCHAR(15),
--     join_date DATE
-- );

-- CREATE TABLE courses(
--     course_id INT PRIMARY KEY,
--     course_name VARCHAR(100),
--     duration_months INT,
--     fee DECIMAL(10,2)
-- );

-- CREATE TABLE enrollements(
--     enrollment_id INT PRIMARY KEY,
--     student_id INT,
--     course_id INT,
--     enroll_date DATE,
--     status VARCHAR(20),
--     FOREIGN KEY (student_id) REFERENCES students(student_id),
--     FOREIGN KEY (course_id) REFERENCES courses(course_id)
-- );

-- INSERT INTO student 
-- VALUES
-- (1,"Rukhmini","Rukhmini@gmail.com",'7989936700','2025-02-16'),
-- (2,"ravi","ravi@gmail.com",'9908651081','2025-03-18'),
-- (3,"priya","priya@gmail.com",'9635478915','2025-03-10'),
-- (4,"geetha","geetha@gmail.com",'7415896287','2025-02-27'),
-- (5,"kiran","kiran@gmail.com",'7894565498','2025-03-02'),
-- (6,"ram","ram@gamil.com",'9648121563','2025-02-18');

-- INSERT INTO courses 
-- VALUES
-- (101,"python",6,30000),
-- (102,"java",6,30000),
-- (103,"data science",4,40000),
-- (104,"web development",5,35000),
-- (105,"machine learning",6,45000),
-- (106,"AI",8,50000);

-- INSERT INTO enrollements 
-- VALUES
-- (1001,1,101,'2025-02-15','active'),
-- (1002,2,102,'2025-03-17','active'),
-- (1003,3,103,'2025-03-09','completed'),
-- (1004,4,104,'2025-02-25','dropped'),
-- (1005,5,105,'2025-03-01','dropped'),
-- (1006,6,106,'2025-02-16','completed');

-- SELECT*
-- FROM
-- student;

-- SELECT
-- course_name,
-- duration_months,
-- fee
-- FROM
-- courses;

-- SELECT
-- s.full_name,
-- c.course_name
-- FROM
-- enrollements e
-- JOIN student s ON e.student_id = s.student_id
-- JOIN courses c ON e.course_id = c.course_id
-- WHERE
-- c.course_name='python';

-- SELECT c.course_name,
-- COUNT(e.student_id) AS total_students
-- FROM
-- courses c
-- LEFT JOIN enrollements e ON c.course_id = e.course_id
-- GROUP BY 
-- c.course_name;

-- SELECT s.full_name,e.status
-- FROM
-- student s
-- JOIN enrollements e ON s.student_id = e.student_id
-- WHERE
-- e.status='active';

-- SELECT s.full_name,
-- c.course_name,
-- e.status
-- FROM
-- enrollements e
-- JOIN student s ON e.student_id=s.student_id
-- JOIN courses c ON e.course_id=c.course_id
-- WHERE
-- s.full_name='ram' AND e.status='completed';

-- SELECT
-- SUM(c.fee) AS total_revenue
-- FROM
-- enrollements e
-- JOIN courses c ON e.course_id=c.course_id
-- WHERE
-- e.status IN ('active','completed');

-- SELECT
-- full_name,
-- join_date
-- FROM
-- student
-- WHERE
-- join_date >'2025-02-16';

-- SELECT
-- AVG(fee)
-- FROM
-- courses;

-- SELECT 
-- s.full_name,
-- c.course_name,
-- e.status
-- FROM
-- enrollements e
-- JOIN student s ON e.student_id = s.student_id
-- JOIN courses c ON e.course_id = c.course_id
-- WHERE
-- e.status='dropped';