-- ============================================================
-- Student Information Portal - Complete DB Setup (MySQL 8)
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_portal;
USE student_portal;

-- ------------------------------------------------------------
-- STEP 1: DROP OLD TABLES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS marks;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS announcements;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS users;

-- ------------------------------------------------------------
-- STEP 2: CREATE TABLES WITH CONSTRAINTS
-- ------------------------------------------------------------

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'STUDENT'
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(50) NOT NULL,
    year INT NOT NULL DEFAULT 1,
    roll_no VARCHAR(50) NOT NULL UNIQUE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(150) NOT NULL,
    semester TINYINT NOT NULL,
    program ENUM('MCA', 'MSCCS', 'BSCCS', 'CYBR', 'DSCI') NOT NULL,
    year TINYINT NOT NULL DEFAULT 0
);

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    classes_held INT NOT NULL DEFAULT 0,
    classes_attended INT NOT NULL DEFAULT 0,
    percentage DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    UNIQUE KEY uq_att_student_course (student_id, course_id),
    CONSTRAINT chk_att CHECK (classes_attended <= classes_held AND classes_held >= 0 AND classes_attended >= 0),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

CREATE TABLE marks (
    marks_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    internal_mark INT NOT NULL DEFAULT 0,
    external_mark INT NOT NULL DEFAULT 0,
    total INT NOT NULL DEFAULT 0,
    UNIQUE KEY uq_marks_student_course (student_id, course_id),
    CONSTRAINT chk_marks CHECK (internal_mark BETWEEN 0 AND 40 AND external_mark BETWEEN 0 AND 60),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

CREATE TABLE announcements (
    announcement_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    announcement_date DATE NOT NULL
);

-- ------------------------------------------------------------
-- STEP 3: INSERT COURSES
-- ------------------------------------------------------------
INSERT INTO courses (course_id, course_code, course_name, semester, program, year) VALUES
-- MCA (Year 1)
(1, 'MCA101', 'Advanced Java Programming', 1, 'MCA', 1),
(2, 'MCA102', 'Database Management Systems', 1, 'MCA', 1),
(3, 'MCA103', 'Data Structures using Python', 1, 'MCA', 1),
-- MSCCS (Year 1)
(4, 'MSC101', 'Advanced Operating Systems', 1, 'MSCCS', 1),
(5, 'MSC102', 'Machine Learning Foundations', 1, 'MSCCS', 1),
(6, 'MSC103', 'Algorithms & Complexity', 1, 'MSCCS', 1),
-- BSCCS (Year 1)
(7, 'BSC101', 'Programming in C', 1, 'BSCCS', 1),
(8, 'BSC102', 'Web Technology Basics', 1, 'BSCCS', 1),
(9, 'BSC103', 'Digital Computer Fundamentals', 1, 'BSCCS', 1),
-- CYBR (Year 1)
(10, 'CYB101', 'Network Security & Cryptography', 1, 'CYBR', 1),
(11, 'CYB102', 'Ethical Hacking & Defence', 1, 'CYBR', 1),
(12, 'CYB103', 'Information Security Audit', 1, 'CYBR', 1),
-- DSCI (Year 1)
(13, 'DSC101', 'Statistical Inference', 1, 'DSCI', 1),
(14, 'DSC102', 'Data Mining & Warehousing', 1, 'DSCI', 1),
(15, 'DSC103', 'Big Data Analytics', 1, 'DSCI', 1);

-- ------------------------------------------------------------
-- STEP 4: INSERT USERS (1 Admin + 30 Students)
-- ------------------------------------------------------------
INSERT INTO users (user_id, username, password, email, role) VALUES
(1, 'admin', 'admin123', 'admin@portal.edu', 'ADMIN'),
-- MCA (user_id 2 to 7)
(2, 'aakash', 'pass123', 'aakash@portal.edu', 'STUDENT'),
(3, 'ananya', 'pass123', 'ananya@portal.edu', 'STUDENT'),
(4, 'arjun', 'pass123', 'arjun@portal.edu', 'STUDENT'),
(5, 'bhavya', 'pass123', 'bhavya@portal.edu', 'STUDENT'),
(6, 'charan', 'pass123', 'charan@portal.edu', 'STUDENT'),
(7, 'deepa', 'pass123', 'deepa@portal.edu', 'STUDENT'),
-- MSCCS (user_id 8 to 13)
(8, 'dinesh', 'pass123', 'dinesh@portal.edu', 'STUDENT'),
(9, 'divya', 'pass123', 'divya@portal.edu', 'STUDENT'),
(10, 'gautam', 'pass123', 'gautam@portal.edu', 'STUDENT'),
(11, 'harini', 'pass123', 'harini@portal.edu', 'STUDENT'),
(12, 'ishaan', 'pass123', 'ishaan@portal.edu', 'STUDENT'),
(13, 'kavya', 'pass123', 'kavya@portal.edu', 'STUDENT'),
-- BSCCS (user_id 14 to 19)
(14, 'karthik', 'pass123', 'karthik@portal.edu', 'STUDENT'),
(15, 'keerthi', 'pass123', 'keerthi@portal.edu', 'STUDENT'),
(16, 'madhav', 'pass123', 'madhav@portal.edu', 'STUDENT'),
(17, 'manoj', 'pass123', 'manoj@portal.edu', 'STUDENT'),
(18, 'meera', 'pass123', 'meera@portal.edu', 'STUDENT'),
(19, 'naveen', 'pass123', 'naveen@portal.edu', 'STUDENT'),
-- CYBR (user_id 20 to 25)
(20, 'nithya', 'pass123', 'nithya@portal.edu', 'STUDENT'),
(21, 'pavan', 'pass123', 'pavan@portal.edu', 'STUDENT'),
(22, 'pooja', 'pass123', 'pooja@portal.edu', 'STUDENT'),
(23, 'pradeep', 'pass123', 'pradeep@portal.edu', 'STUDENT'),
(24, 'priya', 'pass123', 'priya@portal.edu', 'STUDENT'),
(25, 'rahul', 'pass123', 'rahul@portal.edu', 'STUDENT'),
-- DSCI (user_id 26 to 31)
(26, 'rakesh', 'pass123', 'rakesh@portal.edu', 'STUDENT'),
(27, 'ramya', 'pass123', 'ramya@portal.edu', 'STUDENT'),
(28, 'sanjay', 'pass123', 'sanjay@portal.edu', 'STUDENT'),
(29, 'sneha', 'pass123', 'sneha@portal.edu', 'STUDENT'),
(30, 'suresh', 'pass123', 'suresh@portal.edu', 'STUDENT'),
(31, 'varun', 'pass123', 'varun@portal.edu', 'STUDENT');

-- ------------------------------------------------------------
-- STEP 5: INSERT 30 STUDENTS
-- ------------------------------------------------------------
INSERT INTO students (student_id, user_id, student_name, phone, department, year, roll_no) VALUES
-- MCA Students
(1, 2, 'Aakash Kumar', '9800010001', 'MCA', 1, '26MCA001'),
(2, 3, 'Ananya Rao', '9800010002', 'MCA', 1, '26MCA002'),
(3, 4, 'Arjun Reddy', '9800010003', 'MCA', 1, '26MCA003'),
(4, 5, 'Bhavya Sri', '9800010004', 'MCA', 1, '26MCA004'),
(5, 6, 'Charan Teja', '9800010005', 'MCA', 1, '26MCA005'),
(6, 7, 'Deepa Mohan', '9800010006', 'MCA', 1, '26MCA006'),

-- MSCCS Students
(7, 8, 'Dinesh Raj', '9800010007', 'MSCCS', 1, '26MSC001'),
(8, 9, 'Divya Suresh', '9800010008', 'MSCCS', 1, '26MSC002'),
(9, 10, 'Gautam Menon', '9800010009', 'MSCCS', 1, '26MSC003'),
(10, 11, 'Harini Sekar', '9800010010', 'MSCCS', 1, '26MSC004'),
(11, 12, 'Ishaan Nair', '9800010011', 'MSCCS', 1, '26MSC005'),
(12, 13, 'Kavya Pillai', '9800010012', 'MSCCS', 1, '26MSC006'),

-- BSCCS Students
(13, 14, 'Karthik V', '9800010013', 'BSCCS', 1, '26BSC001'),
(14, 15, 'Keerthi S', '9800010014', 'BSCCS', 1, '26BSC002'),
(15, 16, 'Madhav Joshi', '9800010015', 'BSCCS', 1, '26BSC003'),
(16, 17, 'Manoj Gowda', '9800010016', 'BSCCS', 1, '26BSC004'),
(17, 18, 'Meera Iyer', '9800010017', 'BSCCS', 1, '26BSC005'),
(18, 19, 'Naveen Prasad', '9800010018', 'BSCCS', 1, '26BSC006'),

-- CYBR Students
(19, 20, 'Nithya Devi', '9800010019', 'CYBR', 1, '26CYB001'),
(20, 21, 'Pavan Kalyan', '9800010020', 'CYBR', 1, '26CYB002'),
(21, 22, 'Pooja Hegde', '9800010021', 'CYBR', 1, '26CYB003'),
(22, 23, 'Pradeep Chandran', '9800010022', 'CYBR', 1, '26CYB004'),
(23, 24, 'Priya Mani', '9800010023', 'CYBR', 1, '26CYB005'),
(24, 25, 'Rahul Varma', '9800010024', 'CYBR', 1, '26CYB006'),

-- DSCI Students
(25, 26, 'Rakesh Roshan', '9800010025', 'DSCI', 1, '26DSC001'),
(26, 27, 'Ramya Krishnan', '9800010026', 'DSCI', 1, '26DSC002'),
(27, 28, 'Sanjay Dutt', '9800010027', 'DSCI', 1, '26DSC003'),
(28, 29, 'Sneha Ullal', '9800010028', 'DSCI', 1, '26DSC004'),
(29, 30, 'Suresh Gopi', '9800010029', 'DSCI', 1, '26DSC005'),
(30, 31, 'Varun Dhawan', '9800010030', 'DSCI', 1, '26DSC006');

-- ------------------------------------------------------------
-- STEP 6: INSERT ATTENDANCE (All 30 Students x 3 Courses each)
-- ------------------------------------------------------------
INSERT INTO attendance (student_id, course_id, classes_held, classes_attended, percentage) VALUES
-- MCA Students (Courses 1, 2, 3)
(1, 1, 40, 36, 90.00), (1, 2, 45, 41, 91.11), (1, 3, 38, 35, 92.11),
(2, 1, 40, 38, 95.00), (2, 2, 45, 43, 95.56), (2, 3, 38, 36, 94.74),
(3, 1, 40, 32, 80.00), (3, 2, 45, 36, 80.00), (3, 3, 38, 30, 78.95),
(4, 1, 40, 35, 87.50), (4, 2, 45, 39, 86.67), (4, 3, 38, 34, 89.47),
(5, 1, 40, 30, 75.00), (5, 2, 45, 35, 77.78), (5, 3, 38, 29, 76.32),
(6, 1, 40, 39, 97.50), (6, 2, 45, 44, 97.78), (6, 3, 38, 37, 97.37),

-- MSCCS Students (Courses 4, 5, 6)
(7, 4, 40, 34, 85.00), (7, 5, 42, 38, 90.48), (7, 6, 36, 32, 88.89),
(8, 4, 40, 37, 92.50), (8, 5, 42, 40, 95.24), (8, 6, 36, 34, 94.44),
(9, 4, 40, 33, 82.50), (9, 5, 42, 35, 83.33), (9, 6, 36, 30, 83.33),
(10, 4, 40, 36, 90.00), (10, 5, 42, 39, 92.86), (10, 6, 36, 33, 91.67),
(11, 4, 40, 31, 77.50), (11, 5, 42, 33, 78.57), (11, 6, 36, 29, 80.56),
(12, 4, 40, 38, 95.00), (12, 5, 42, 41, 97.62), (12, 6, 36, 35, 97.22),

-- BSCCS Students (Courses 7, 8, 9)
(13, 7, 40, 35, 87.50), (13, 8, 40, 36, 90.00), (13, 9, 35, 32, 91.43),
(14, 7, 40, 32, 80.00), (14, 8, 40, 33, 82.50), (14, 9, 35, 29, 82.86),
(15, 7, 40, 39, 97.50), (15, 8, 40, 38, 95.00), (15, 9, 35, 34, 97.14),
(16, 7, 40, 30, 75.00), (16, 8, 40, 31, 77.50), (16, 9, 35, 27, 77.14),
(17, 7, 40, 36, 90.00), (17, 8, 40, 37, 92.50), (17, 9, 35, 33, 94.29),
(18, 7, 40, 34, 85.00), (18, 8, 40, 35, 87.50), (18, 9, 35, 30, 85.71),

-- CYBR Students (Courses 10, 11, 12)
(19, 10, 42, 38, 90.48), (19, 11, 38, 35, 92.11), (19, 12, 40, 37, 92.50),
(20, 10, 42, 35, 83.33), (20, 11, 38, 32, 84.21), (20, 12, 40, 34, 85.00),
(21, 10, 42, 40, 95.24), (21, 11, 38, 37, 97.37), (21, 12, 40, 39, 97.50),
(22, 10, 42, 32, 76.19), (22, 11, 38, 29, 76.32), (22, 12, 40, 31, 77.50),
(23, 10, 42, 37, 88.10), (23, 11, 38, 34, 89.47), (23, 12, 40, 36, 90.00),
(24, 10, 42, 39, 92.86), (24, 11, 38, 36, 94.74), (24, 12, 40, 38, 95.00),

-- DSCI Students (Courses 13, 14, 15)
(25, 13, 40, 36, 90.00), (25, 14, 44, 40, 90.91), (25, 15, 38, 35, 92.11),
(26, 13, 40, 38, 95.00), (26, 14, 44, 42, 95.45), (26, 15, 38, 37, 97.37),
(27, 13, 40, 31, 77.50), (27, 14, 44, 34, 77.27), (27, 15, 38, 30, 78.95),
(28, 13, 40, 35, 87.50), (28, 14, 44, 38, 86.36), (28, 15, 38, 33, 86.84),
(29, 13, 40, 33, 82.50), (29, 14, 44, 36, 81.82), (29, 15, 38, 32, 84.21),
(30, 13, 40, 39, 97.50), (30, 14, 44, 43, 97.73), (30, 15, 38, 36, 94.74);

-- ------------------------------------------------------------
-- STEP 7: INSERT MARKS (All 30 Students x 3 Courses each)
-- ------------------------------------------------------------
INSERT INTO marks (student_id, course_id, internal_mark, external_mark, total) VALUES
-- MCA Students
(1, 1, 34, 52, 86), (1, 2, 36, 54, 90), (1, 3, 35, 51, 86),
(2, 1, 38, 56, 94), (2, 2, 39, 58, 97), (2, 3, 37, 55, 92),
(3, 1, 28, 42, 70), (3, 2, 30, 45, 75), (3, 3, 29, 44, 73),
(4, 1, 32, 48, 80), (4, 2, 33, 50, 83), (4, 3, 31, 47, 78),
(5, 1, 26, 40, 66), (5, 2, 28, 41, 69), (5, 3, 27, 39, 66),
(6, 1, 39, 57, 96), (6, 2, 40, 59, 99), (6, 3, 38, 58, 96),

-- MSCCS Students
(7, 4, 33, 49, 82), (7, 5, 35, 53, 88), (7, 6, 34, 50, 84),
(8, 4, 37, 55, 92), (8, 5, 38, 57, 95), (8, 6, 36, 54, 90),
(9, 4, 30, 45, 75), (9, 5, 31, 47, 78), (9, 6, 29, 43, 72),
(10, 4, 35, 52, 87), (10, 5, 36, 54, 90), (10, 6, 34, 51, 85),
(11, 4, 27, 41, 68), (11, 5, 28, 42, 70), (11, 6, 26, 39, 65),
(12, 4, 38, 58, 96), (12, 5, 39, 59, 98), (12, 6, 37, 56, 93),

-- BSCCS Students
(13, 7, 32, 48, 80), (13, 8, 34, 50, 84), (13, 9, 33, 49, 82),
(14, 7, 29, 43, 72), (14, 8, 31, 46, 77), (14, 9, 30, 45, 75),
(15, 7, 39, 57, 96), (15, 8, 38, 58, 96), (15, 9, 37, 56, 93),
(16, 7, 25, 38, 63), (16, 8, 27, 40, 67), (16, 9, 26, 39, 65),
(17, 7, 35, 53, 88), (17, 8, 36, 54, 90), (17, 9, 34, 51, 85),
(18, 7, 31, 47, 78), (18, 8, 33, 49, 82), (18, 9, 32, 48, 80),

-- CYBR Students
(19, 10, 36, 54, 90), (19, 11, 35, 52, 87), (19, 12, 34, 51, 85),
(20, 10, 30, 45, 75), (20, 11, 32, 48, 80), (20, 12, 31, 46, 77),
(21, 10, 39, 58, 97), (21, 11, 38, 57, 95), (21, 12, 39, 59, 98),
(22, 10, 27, 40, 67), (22, 11, 28, 41, 69), (22, 12, 26, 39, 65),
(23, 10, 34, 51, 85), (23, 11, 33, 50, 83), (23, 12, 35, 52, 87),
(24, 10, 37, 55, 92), (24, 11, 36, 54, 90), (24, 12, 38, 56, 94),

-- DSCI Students
(25, 13, 34, 52, 86), (25, 14, 35, 53, 88), (25, 15, 33, 50, 83),
(26, 13, 38, 57, 95), (26, 14, 39, 58, 97), (26, 15, 37, 56, 93),
(27, 13, 28, 42, 70), (27, 14, 29, 44, 73), (27, 15, 27, 41, 68),
(28, 13, 33, 49, 82), (28, 14, 32, 48, 80), (28, 15, 34, 51, 85),
(29, 13, 31, 46, 77), (29, 14, 30, 45, 75), (29, 15, 32, 47, 79),
(30, 13, 39, 58, 97), (30, 14, 40, 59, 99), (30, 15, 38, 57, 95);

-- ------------------------------------------------------------
-- STEP 8: INSERT 12 MONTHS OF ANNOUNCEMENTS (3 Events / Month = 36 Total)
-- ------------------------------------------------------------
INSERT INTO announcements (announcement_id, title, description, announcement_date) VALUES
-- January 2026
(1, 'New Academic Year Commences', 'Welcome students! Spring semester classes begin today across all departments.', '2026-01-05'),
(2, 'Course Add/Drop Deadline', 'Students can make changes to their course registrations until 5:00 PM today.', '2026-01-16'),
(3, 'Republic Day Celebration', 'Flag hoisting ceremony will be held in the campus courtyard at 8:30 AM.', '2026-01-26'),

-- February 2026
(4, 'Annual Tech Fest Launch', 'Registrations are now open for code hackathons, web design, and quiz events.', '2026-02-04'),
(5, 'Guest Lecture: Cloud Computing', 'Industry expert Mr. K. Sharma presents modern microservices architectures.', '2026-02-14'),
(6, 'Blood Donation Drive', 'NSS unit organizes a voluntary blood donation camp in the health center.', '2026-02-24'),

-- March 2026
(7, 'Internal Assessment - 1', 'First internal tests commence for all postgraduate and undergraduate batches.', '2026-03-05'),
(8, 'International Women''s Day Event', 'Special seminar on women leadership in STEM at the main auditorium.', '2026-03-08'),
(9, 'Sports Day Meet', 'Annual inter-department track and field sports tournaments commence.', '2026-03-23'),

-- April 2026
(10, 'Mid-Semester Lab Review', 'Students must submit signed practical lab observation manuals this week.', '2026-04-06'),
(11, 'Placement Readiness Training', 'Aptitude and soft skill mock interview sessions begin for pre-final years.', '2026-04-16'),
(12, 'Annual Cultural Fest - Tarang', 'Two-day music, drama, and art festival across campus open-air stages.', '2026-04-25'),

-- May 2026
(13, 'Internal Assessment - 2', 'Second internal test evaluation cycle commences this week.', '2026-05-04'),
(14, 'Project Synopsis Submission', 'Final deadline to submit capstone project abstracts to department HODs.', '2026-05-15'),
(15, 'Semester Practical Exams', 'Practical lab viva-voce examinations will be conducted by external examiners.', '2026-05-26'),

-- June 2026
(16, 'Semester Theory Examinations', 'End-semester university theory exams commence as per schedule.', '2026-06-03'),
(17, 'World Environment Day Camp', 'Tree plantation and green campus drive near the student center.', '2026-06-05'),
(18, 'Summer Vacation Notice', 'Odd semester summer break starts following the last theory exam paper.', '2026-06-25'),

-- July 2026
(19, 'Semester Results Published', 'Even semester results are published on the portal. Revaluation opens.', '2026-07-06'),
(20, 'Tuition Fee Payment Window', 'Fee portal is open for upcoming semester payment without late fee.', '2026-07-17'),
(21, 'Orientation for Freshers', 'Induction and departmental orientation program for newly admitted batches.', '2026-07-28'),

-- August 2026
(22, 'Odd Semester Classes Begin', 'Regular lectures commence for all programs as per revised timetable.', '2026-08-04'),
(23, 'Independence Day Observance', 'Cultural performances and patriotic address by the Principal at 8:00 AM.', '2026-08-15'),
(24, 'Student Council Elections', 'Voting for department student representatives takes place online.', '2026-08-26'),

-- September 2026
(25, 'Teachers'' Day Celebrations', 'Special assembly and recognition awards organized by the student body.', '2026-09-05'),
(26, 'Cybersecurity Awareness Workshop', 'Hands-on session on digital footprint and defense organized by CYBR dept.', '2026-09-15'),
(27, 'Mid-Term Attendance Audit', 'Students with attendance below 75% must contact faculty advisors.', '2026-09-28'),

-- October 2026
(28, 'Gandhi Jayanti Holiday', 'College campus remains closed. Classes resume the following working day.', '2026-10-02'),
(29, 'Campus Placement Season Begins', 'Top IT recruitments commence. Eligible registered students check slots.', '2026-10-14'),
(30, 'Deepavali Vacation Notice', 'College remains closed for Deepavali festival celebrations.', '2026-10-28'),

-- November 2026
(31, 'Kannada Rajyotsava Celebrations', 'Cultural performances celebrating state foundation day at the main hall.', '2026-11-03'),
(32, 'Model Lab Examinations', 'Pre-university model practical sessions conducted across computer labs.', '2026-11-13'),
(33, 'Final Project Viva-Voce', 'Evaluation panel reviews working code demo and capstone project reports.', '2026-11-25'),

-- December 2026
(34, 'End-Semester Theory Exams', 'Final semester written examinations commence as per university schedule.', '2026-12-04'),
(35, 'Winter Recess Begins', 'Academic activities conclude for the year. College reopens in January.', '2026-12-21'),
(36, 'Christmas & Year-End Greetings', 'Season''s greetings to all faculty, staff, and students.', '2026-12-25');