-- Job 8 — SomeCompany database: CREATE, INSERT, UPDATE, DELETE and joins

-- Q1: create the database only if it does not exist yet
-- (DROP first so the script can be re-run from scratch)
DROP DATABASE IF EXISTS SomeCompany;
CREATE DATABASE IF NOT EXISTS SomeCompany;
USE SomeCompany;

-- Q3: Departments (created first, because Employees points to it)
CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    department_head INT,
    location        VARCHAR(50)
);

-- Q2: Employees
CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    birthdate     DATE,
    position      VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

SHOW TABLES;

-- Data from the subject: 3 departments and 12 employees
INSERT INTO Departments (department_id, department_name, department_head, location) VALUES
    (1, 'IT',                 11, 'Headquarters'),
    (2, 'Project Management',  2, 'Branch Office West'),
    (3, 'Human Resources',     6, 'Branch Office East');

INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id) VALUES
    (1,  'John',   'Doe',      '1990-05-15', 'Software Engineer',      1),
    (2,  'Jane',   'Smith',    '1985-08-20', 'Project Manager',        2),
    (3,  'Mike',   'Johnson',  '1992-03-10', 'Data Analyst',           1),
    (4,  'Emily',  'Brown',    '1988-12-03', 'UX Designer',            1),
    (5,  'Alex',   'Williams', '1995-06-28', 'Software Developer',     1),
    (6,  'Sarah',  'Miller',   '1987-09-18', 'HR Specialist',          3),
    (7,  'Ethan',  'Clark',    '1991-02-14', 'Database Administrator', 1),
    (8,  'Olivia', 'Garcia',   '1984-07-22', 'Marketing Manager',      2),
    (9,  'Emilia', 'Clark',    '1986-01-12', 'HR Manager',             3),
    (10, 'Daniel', 'Taylor',   '1993-11-05', 'Systems Analyst',        1),
    (11, 'William','Lee',      '1994-08-15', 'Software Engineer',      1),
    (12, 'Sophia', 'Baker',    '1990-06-25', 'IT Manager',             2);

-- Q4: insert 6 new employees
INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id) VALUES
    (13, 'Lina',   'Haddad',   '1996-04-02', 'Data Engineer',          1),
    (14, 'Hugo',   'Martin',   '1989-10-11', 'Scrum Master',           2),
    (15, 'Nadia',  'Benali',   '1993-01-27', 'Recruiter',              3),
    (16, 'Tom',    'Dupont',   '1997-07-19', 'DevOps Engineer',        1),
    (17, 'Ines',   'Moreau',   '1991-12-08', 'Payroll Officer',        3),
    (18, 'Lucas',  'Bernard',  '1998-03-30', 'Junior Developer',       1);

-- NOW THAT EMPLOYEES EXIST, DEPARTMENT_HEAD CAN BECOME A FOREIGN KEY TOO
ALTER TABLE Departments
    ADD FOREIGN KEY (department_head) REFERENCES
Employees(employee_id);

-- Q5: name and position of every employee
SELECT first_name, last_name, position
FROM Employees;

-- Q6: update the position of one employee
UPDATE Employees
SET position = 'Senior Software Engineer'
WHERE employee_id = 1;

SELECT employee_id, first_name, position
FROM Employees
WHERE employee_id = 1;

-- Q7: Delete one employee
DELETE FROM Employees
WHERE employee_id = 18;

SELECT COUNT(*) AS nb_employees
FROM Employees;

-- Q8: name, department and office of every employee
SELECT first_name, last_name, department_name, location
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id;

-- Q9: members of each team, using a filter (IT, then management, then HR)
SELECT first_name, last_name, position
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
WHERE department_name = 'IT';

SELECT first_name, last_name, position
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
WHERE department_name = 'Project Management';

SELECT first_name, last_name, position
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
WHERE department_name = 'Human Resources';

-- Q10: departments in alphabetical order, with the head of each department
SELECT department_name, first_name AS head_first_name, last_name AS head_last_name
FROM Departments
JOIN Employees ON Departments.department_head = Employees.employee_id
ORDER BY department_name ASC;

-- Q11: new Marketing department; Olivia (Marketing Manager) moves there + 2 new hires
INSERT INTO Departments (department_id, department_name, department_head, location) VALUES
    (4, 'Marketing', 8, 'Headquarters');

UPDATE Employees
SET department_id = 4
WHERE employee_id = 8;

INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id) VALUES
    (19, 'Chloe', 'Lambert', '1995-09-14', 'Community Manager',  4),
    (20, 'Yanis', 'Rahmani', '1997-02-21', 'Content Strategist', 4);

SELECT first_name, last_name, position
FROM Employees
WHERE department_id = 4;

-- Q12: Projects table
CREATE TABLE Projects (
    project_id    INT PRIMARY KEY,
    project_name  VARCHAR(100) NOT NULL,
    start_date    DATE,
    end_date      DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Projects (project_id, project_name, start_date, end_date, department_id) VALUES
    (1, 'Website redesign',         '2026-01-05', '2026-03-20', 1),
    (2, 'Data warehouse migration', '2026-02-01', '2026-07-31', 1),
    (3, 'Internal chatbot',         '2026-04-01', '2026-05-15', 1),
    (4, 'Security audit',           '2026-06-01', '2026-06-30', 1),
    (5, 'Spring campaign',          '2026-03-01', '2026-04-15', 4),
    (6, 'New brand logo',           '2026-05-01', '2026-08-31', 4),
    (7, 'Agile training',           '2026-01-15', '2026-02-15', 2),
    (8, 'Onboarding process',       '2026-03-01', '2026-04-30', 3);

-- Q12 analysis 1: number of projects and average duration, IT vs Marketing
SELECT department_name,
       COUNT(*) AS nb_projects,
       ROUND(AVG(DATEDIFF(end_date, start_date))) AS avg_duration_days
FROM Projects
JOIN Departments ON Projects.department_id = Departments.department_id
WHERE department_name IN ('IT', 'Marketing')
GROUP BY department_name;

-- Q12 analysis 2: team size, IT vs Marketing
SELECT department_name, COUNT(*) AS nb_employees
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
WHERE department_name IN ('IT', 'Marketing')
GROUP BY department_name;

-- Conclusion: IT runs 4 projects with 9 people (~0.44 project per person),
-- Marketing runs 2 projects with 3 people (~0.67 project per person).
-- Marketing is smaller but more productive per employee.