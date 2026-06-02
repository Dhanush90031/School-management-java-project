-- =========================
-- DATABASE
-- =========================
CREATE DATABASE smart_school;
USE smart_school;
CREATE TABLE userregister (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(50) DEFAULT 'STUDENT',
    status INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE userregister
MODIFY role VARCHAR(50) DEFAULT 'User';


select * from userregister;
update students set status=1 where student_id=62;
-- =========================
-- USERS (LOGIN TABLE)
-- =========================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN','TEACHER') NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
insert into users (username,password,role,full_name,created_at) values ('admin','admin123','ADMIN','RAM',NOW());

alter table users add status TINYINT DEFAULT 1;

-- =========================
-- TEACHERS
-- =========================
CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    gender ENUM('MALE','FEMALE') NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    qualification VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
select * from users
insert into users values(16,'ks',123456,'TEACHER','kishore',now(),1)
insert into teachers values(15,16,'Male','kddhanush24@gmail.com',8765456768,'BE')
-- =========================
-- CLASSES
-- =========================
CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    section VARCHAR(10),
    class_teacher VARCHAR(100),
    status TINYINT DEFAULT 1
);
ALTER TABLE classes DROP COLUMN class_teacher;
ALTER TABLE classes
ADD COLUMN class_teacher INT;
ALTER TABLE classes
ADD CONSTRAINT fk_class_teacher
FOREIGN KEY (class_teacher) REFERENCES teachers(teacher_id);

-- =========================
-- STUDENTS
-- =========================
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender ENUM('MALE','FEMALE') NOT NULL,
    class_id INT,
    roll_no VARCHAR(20),
    dob DATE,
    phone VARCHAR(20),
    address TEXT,
    status TINYINT DEFAULT 1,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);
select * from students
insert into students (student_id,full_name,email,gender,class_id,phone,status) values(1,'Ajith','ajith@gmail.com','MALE',1,7655678765,1),(2,'kumar','kumar@gmail.com','MALE',1,9758864678,1);
ALTER TABLE subjects
ADD CONSTRAINT fk_teacher
FOREIGN KEY (teacher_id)
REFERENCES teachers(teacher_id);

ALTER TABLE students
ADD COLUMN email VARCHAR(100) UNIQUE AFTER full_name;

-- =========================
-- ATTENDANCE
-- =========================
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present','Absent') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- =========================
-- EXAMS
-- =========================
CREATE TABLE exams (
    exam_id INT AUTO_INCREMENT PRIMARY KEY,
    exam_name VARCHAR(100),
    class_id INT,
    exam_date DATE,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);
SELECT * FROM exams;
SELECT * FROM classes;

SELECT exam_id, exam_name, class_id, exam_date FROM exams;

-- =========================
-- RESULTS
-- =========================
CREATE TABLE results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    exam_id INT,
    marks INT,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id)
);
ALTER TABLE results ADD COLUMN exam_date DATE;

-- =========================
-- FEES
-- =========================
CREATE TABLE fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    status ENUM('PAID','PENDING') DEFAULT 'PAID',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

ALTER TABLE fees ADD COLUMN payment_mode VARCHAR(50) DEFAULT 'Cash';

INSERT INTO fees (student_id, amount, payment_date, status)
VALUES
(1, 15000, CURDATE(), 'PAID'),
(2, 15000, CURDATE(), 'PAID');



-- =========================
-- NOTICES
-- =========================
CREATE TABLE IF NOT EXISTS notices (
    notice_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    message TEXT,
    posted_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE settings (
    setting_id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(50) NOT NULL,
    setting_value VARCHAR(200) NOT NULL,
    description VARCHAR(255)
);
DESC attendance;
select * from attendance
CHANGE date attendance_date DATE NOT NULL;



-- =========================
-- SAMPLE ADMIN USER
-- =========================
INSERT INTO users (username, password, role, full_name)
VALUES ('admin', 'admin123', 'ADMIN', 'School Admin');

-- =========================
-- SAMPLE TEACHER USER
-- =========================
INSERT INTO users (username, password, role, full_name)
VALUES ('teacher1', 'teacher123', 'TEACHER', 'Ravi Kumar');

INSERT INTO teachers (user_id, gender, email, phone, qualification)
VALUES (2, 'MALE', 'ravi@gmail.com', '9876543210', 'M.Sc, B.Ed');

-- =========================
-- SAMPLE CLASS
-- =========================
INSERT INTO classes (class_name, section, class_teacher)
VALUES ('10', 'A', 'Ravi Kumar');

-- =========================
-- SAMPLE STUDENTS
-- =========================
INSERT INTO students (full_name, gender, class_id, roll_no, phone)
VALUES
('Arun', 'MALE', 1, '10A01', '9000000001'),
('Priya', 'FEMALE', 1, '10A02', '9000000002');

-- =========================
-- SAMPLE FEES
-- =========================
INSERT INTO fees (student_id, amount, payment_date, payment_mode)
VALUES
(1, 15000, CURDATE(), 'Cash'),
(2, 15000, CURDATE(), 'Online');

-- Subjects
CREATE TABLE subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100),
    class_id INT,
    teacher_id INT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);



CREATE TABLE marks (
    marks_id INT AUTO_INCREMENT PRIMARY KEY,

    exam_id INT NOT NULL,
    student_id INT NOT NULL,
    marks INT NOT NULL,

    status TINYINT DEFAULT 1,

    FOREIGN KEY (exam_id) REFERENCES exams(exam_id)
        ON DELETE CASCADE,

    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,

    UNIQUE (exam_id, student_id)
);
CREATE TABLE timetable (
    timetable_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id INT NOT NULL,
    subject_id INT NOT NULL,
    teacher_id INT NOT NULL,
    day VARCHAR(10) NOT NULL,
    start_time VARCHAR(10) NOT NULL,
    end_time VARCHAR(10) NOT NULL,
    status TINYINT DEFAULT 1,

    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);
select * from timetable
SELECT timetable_id, class_id, subject_id, teacher_id, day, start_time, end_time, status
FROM timetable;
UPDATE timetable
SET status = 1
WHERE timetable_id > 0;
SELECT
  t.timetable_id,
  c.class_id,
  s.subject_id,
  te.teacher_id
FROM timetable t
LEFT JOIN classes c ON t.class_id = c.class_id
LEFT JOIN subjects s ON t.subject_id = s.subject_id
LEFT JOIN teachers te ON t.teacher_id = te.teacher_id;
SELECT DATABASE();
CREATE TABLE homework_submission (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    homework_id INT NOT NULL,
    student_id INT NOT NULL,
    submission_date DATE NOT NULL,
    status ENUM('SUBMITTED','NOT_SUBMITTED') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);
