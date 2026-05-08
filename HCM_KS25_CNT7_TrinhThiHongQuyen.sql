create database CompanyDB;
use CompanyDB;

CREATE TABLE Department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
	location VARCHAR(100)
);

CREATE TABLE Employee (
	emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(50) NOT NULL,
    emp_id INT,
    star_date DATE DEFAULT(CURRENT_DATE),
    end_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

ALTER TABLE Project 
MODIFY project_name VARCHAR(200);

ALTER TABLE Project
ADD CONSTRAINT end_date CHECK (end_date > star_date);


INSERT INTO Department (dept_name, location)
VALUES
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'Da Nang');


INSERT INTO Employee (emp_name, gender, birth_date, salary, dept_id, email)
VALUES
('Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
('Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
('Le Minh C', 1, '1988-10-10', 2000, 1, 'c@gmail.com'),
('Pham Thi D', 0, '1992-12-05', 1800, 1, 'd@gmail.com');

INSERT INTO Project (project_name, emp_id, star_date, end_date)
VALUES 
('Website Redesign', 1, 2024-01-01, 2024-06-01),
('Recruitment System', 3, 2024-02-01, 2024-08-01),
('Marketing Campaign', 4, 2024-03-01, NULL);


UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

DELETE FROM Project
WHERE start_date <  '2024-02-01';
