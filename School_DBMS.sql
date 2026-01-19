CREATE DATABASE IF NOT EXISTS School_DBMS;
USE School_DBMS;

CREATE TABLE students(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    gender ENUM("MALE", "FEMALE", "OTHERS") NOT NULL,
    date_of_birth DATE,
    email VARCHAR(50) UNIQUE
    );

CREATE TABLE teachers(
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
	first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(15) NOT NULL
    );

CREATE TABLE classes(
	class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(20) NOT NULL,
    section VARCHAR(20) NOT NULL,
	teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
    );

CREATE TABLE subjects(
	subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(50) NOT NULL,
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
    );

CREATE TABLE enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    class_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    enrollment_date DATE
    );
    
CREATE TABLE exams(
	exam_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_id INT,
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
    exam_name VARCHAR(50) NOT NULL,
    exam_date DATE
    );
    
CREATE TABLE marks(
	mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    exam_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id),
    marks_obtained INT
    );
