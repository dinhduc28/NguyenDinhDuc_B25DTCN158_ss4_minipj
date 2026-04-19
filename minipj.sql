CREATE DATABASE MINIPJ ;
USE MINIPJ;

--  TẠO BẢNG 
-- Sinh viên

CREATE TABLE STUDENT(
     ID_STUDENT INT primary KEY,
     NAME_STUDENT VARCHAR(80) NOT NULL,
     EMAIL_STUDENT VARCHAR(50) UNIQUE NOT NULL,
     DATEBIRTH DATE NOT NULL
     
);


-- Giảng viên (Teacher)
CREATE TABLE TEACHER(
    ID_TEACHER INT PRIMARY KEY,
    NAME_TEACHER VARCHAR(100) NOT NULL,
    EMAIL_TEACHER VARCHAR(50) UNIQUE NOT NULL
);



-- Khóa học (Course)

CREATE TABLE COURSE (
    COURSE_ID VARCHAR(10) PRIMARY KEY,
    COURSE_NAME VARCHAR(100) NOT NULL,
    COURSE_DESCRIPTION TEXT, -- MÔ TẢ KHÁO HỌC 
    TOTAL_SESSIONS INT CHECK ( TOTAL_SESSIONS > 0),
    TEACHER_ID INT,
    FOREIGN KEY ( TEACHER_ID) REFERENCES TEACHER(ID_TEACHER)
);
-- Đăng ký học (Enrollment)

CREATE TABLE ENROLLMENT(
   STUDENT_ID INT ,
   COURSE_ID VARCHAR(10),
   REGISTRATION_DATE DATE NOT NULL,
   PRIMARY KEY( STUDENT_ID,COURSE_ID),  FOREIGN KEY (STUDENT_ID) REFERENCES STUDENT(ID_STUDENT),
    FOREIGN KEY ( COURSE_ID ) REFERENCES COURSE(COURSE_ID)
   
);
-- KẾT QUẢ HỌC TẬP
CREATE TABLE SCORE(
    STUDENT_ID INT,
    COURSE_ID VARCHAR(10),
    MID_SCORE FLOAT CHECK (
        MID_SCORE BETWEEN 0 AND 10
    ),
    FINAL_SCORE FLOAT CHECK (
         FINAL_SCORE BETWEEN 0 AND 10
    ),
    PRIMARY KEY (STUDENT_ID, COURSE_ID),
    FOREIGN KEY (STUDENT_ID, COURSE_ID) REFERENCES  ENROLLMENT ( STUDENT_ID,  COURSE_ID)
);

-- Nhập dữ liệu ban đầu
-- STUDENT
INSERT INTO STUDENT (ID_STUDENT, NAME_STUDENT, EMAIL_STUDENT, DATEBIRTH)
VALUES
(1, 'Nguyen Van A', 'a@gmail.com', '2003-05-10'),
(2, 'Tran Thi B', 'b@gmail.com', '2002-08-15'),
(3, 'Le Van C', 'c@gmail.com', '2003-12-01'),
(4, 'Pham Thi D', 'd@gmail.com', '2001-03-22'),
(5, 'Hoang Van E', 'e@gmail.com', '2004-07-30');

-- TEACHER
INSERT INTO TEACHER (ID_TEACHER, NAME_TEACHER, EMAIL_TEACHER)
VALUES
(1, 'Nguyen Van An', 'an@gmail.com'),
(2, 'Tran Thi Binh', 'binh@gmail.com'),
(3, 'Le Van Cuong', 'cuong@gmail.com'),
(4, 'Pham Thi Dao', 'dao@gmail.com'),
(5, 'Hoang Van Em', 'em@gmail.com');


-- KHÓA HỌC
INSERT INTO COURSE (COURSE_ID, COURSE_NAME, COURSE_DESCRIPTION, TOTAL_SESSIONS, TEACHER_ID)
VALUES
('C01', 'SQL Co Ban', 'Hoc ve truy van du lieu', 20, 1),
('C02', 'Lap Trinh C', 'Lap trinh co ban bang C', 25, 2),
('C03', 'Python Co Ban', 'Nhap mon Python', 30, 3),
('C04', 'Web HTML CSS', 'Thiet ke web co ban', 15, 4),
('C05', 'Java OOP', 'Lap trinh huong doi tuong Java', 35, 5);

 -- ĐĂNG KÝ KHÓA HỌC 
 INSERT INTO ENROLLMENT (STUDENT_ID, COURSE_ID, REGISTRATION_DATE)
VALUES
(1, 'C01', '2024-01-10'),
(1, 'C02', '2024-01-12'),
(2, 'C01', '2024-01-11'),
(3, 'C03', '2024-01-15'),
(4, 'C04', '2024-01-18'),
(5, 'C05', '2024-01-20');

-- KẾT QUẢ HỌC TẬP
INSERT INTO SCORE (STUDENT_ID, COURSE_ID, MID_SCORE, FINAL_SCORE)
VALUES
(1, 'C01', 7.5, 8.0),
(1, 'C02', 6.0, 7.0),
(2, 'C01', 8.5, 9.0),
(3, 'C03', 5.5, 6.5),
(4, 'C04', 9.0, 9.5);

-- Cập nhật dữ liệu
-- Cập nhật email cho một sinh viên
-- Cập nhật mô tả cho một khóa học
-- Cập nhật điểm cuối kỳ cho một sinh viên
UPDATE STUDENT
SET EMAIL_STUDENT = 'newemail@gmail.com'
WHERE ID_STUDENT = 1;

UPDATE COURSE
SET COURSE_DESCRIPTION = 'Khoa hoc SQL nang cao'
WHERE COURSE_ID = 'C01';

UPDATE SCORE
SET FINAL_SCORE = 9.0
WHERE STUDENT_ID = 1 AND COURSE_ID = 'C01';

-- XÓA DỮ LIỆU
 -- Xóa một lượt đăng ký học không hợp lệ
-- Xóa kết quả học tập tương ứng (nếu cần)

DELETE FROM ENROLLMENT
WHERE STUDENT_ID = 1 AND COURSE_ID = 'C01';

DELETE FROM SCORE
WHERE STUDENT_ID = 1 AND COURSE_ID = 'C01';

-- Truy vấn dữ liệu
-- Lấy danh sách tất cả sinh viên (Student)
-- Lấy danh sách giảng viên (Teacher)
-- Lấy danh sách các khóa học (Course)
-- Lấy thông tin các lượt đăng ký khóa học (Enrollment)
-- Lấy thông tin các lần đánh giá kết quả (Score)
SELECT * FROM STUDENT;
SELECT * FROM TEACHER;
SELECT * FROM COURSE;
SELECT * FROM ENROLLMENT;
SELECT * FROM SCORE;















