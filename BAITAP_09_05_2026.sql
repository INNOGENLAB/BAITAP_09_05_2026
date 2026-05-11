-- 1. Tạo Database
CREATE DATABASE StudentManagement_Pro;
USE StudentManagement_Pro;

-- 2. Bảng Khoa 
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255)
);

-- 3. Bảng Giảng viên 
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE SET NULL
);

-- 4. Bảng Sinh viên 
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    dept_id INT,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE SET NULL
);

-- 5. Bảng Học phần 
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    credits INT CHECK (credits > 0)
);

-- 6. Bảng Lớp học phần 
CREATE TABLE Classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    instructor_id INT,
    semester VARCHAR(10), -- Ví dụ: HK1, HK2
    academic_year VARCHAR(15), -- Ví dụ: 2025-2026
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

-- 7. Bảng Đăng ký 
CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    class_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id) ON DELETE CASCADE
);


-- CHÈN DỮ LIỆU MẪU 


INSERT INTO Departments (dept_name, office_location) VALUES 
('Công nghệ thông tin 1', 'Tầng 5, Nhà A2'),
('Viễn thông 1', 'Tầng 3, Nhà A1');

INSERT INTO Instructors (full_name, email, dept_id) VALUES 
('Lê Hà Thanh Sang', 'sanglht@ptit.edu.vn', 1),
('Nguyễn Văn B', 'bnv@ptit.edu.vn', 1);

INSERT INTO Students (full_name, dob, gender, email, dept_id) VALUES 
('Lê Phước Lộc', '2007-01-01', 'Male', 'loclp@student.ptit.edu.vn', 1),
('Trần Thị C', '2007-05-12', 'Female', 'ctt@student.ptit.edu.vn', 1);

INSERT INTO Courses (course_name, credits) VALUES 
('Lập trình C/C++', 3),
('Cơ sở dữ liệu', 3),
('Frontend Development', 2);

INSERT INTO Classes (course_id, instructor_id, semester, academic_year) VALUES 
(1, 1, 'HK1', '2025-2026'),
(2, 1, 'HK2', '2025-2026');

INSERT INTO Enrollments (student_id, class_id, midterm_score, final_score) VALUES 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.5);