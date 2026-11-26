USE DA8;
CREATE TABLE DEPARTMENTS ( 
dept_id int primary key,
dept_name varchar(50) not null unique,
location varchar(50) default 'hyderabd',
budget decimal(10,2) check (budget>0)
);
DROP TABLE STUDENTS;
CREATE TABLE STUDENTS (
STUDENT_ID INT PRIMARY KEY,
STUDENT_NAME VARCHAR(100) NOT NULL,
EMAIL VARCHAR(100),
AGE INT CHECK(AGE>=18),
GENDER VARCHAR(10) NOT NULL,
CITY VARCHAR(50) DEFAULT'HYDERABAD',
FEES DECIMAL(10,2) CHECK(FEES>=0),
DEPT_ID INT,
FOREIGN KEY(DEPT_ID)REFERENCES DEPARTMENTS(DEPT_ID)
);
INSERT INTO DEPARTMENTS(DEPT_ID,DEPT_NAME,LOCATION,BUDGET)
VALUES(101,'CSE','VISAKHAPATNAM',50000),
(102,'DATA ANALYTICS','HYDERABAD',60000),
(103,'HUMAN RESOURCE','BANGLORE',70000),
(104,'FINANCE','CHENNAI',40000),
(105,'MARKETING','MUMBAI',80000);
SELECT*FROM DEPARTMENTS;
INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 22, 'Male', 'Visakhapatnam', 25000, 101),
(2, 'Priya Reddy', 'priya@gmail.com', 21, 'Female', 'Hyderabad', 30000, 102),
(3, 'Rahul Kumar', 'rahul@gmail.com', 23, 'Male', 'Bangalore', 28000, 103),
(4, 'Sneha Rao', 'sneha@gmail.com', 20, 'Female', 'Chennai', 22000, 104),
(5, 'Arjun Mehta', 'arjun@gmail.com', 24, 'Male', 'Mumbai', 35000, 105),
(6, 'Kavya Nair', 'kavya@gmail.com', 22, 'Female', 'Pune', 27000, 101),
(7, 'Vikram Singh', 'vikram@gmail.com', 25, 'Male', 'Delhi', 32000, 102),
(8, 'Ananya Das', 'ananya@gmail.com', 21, 'Female', 'Kolkata', 26000, 103),
(9, 'Rohan Verma', 'rohan@gmail.com', 23, 'Male', 'Jaipur', 29000, 104),
(10, 'Meera Joshi', 'meera@gmail.com', 20, 'Female', ' ', 24000, 105);

SELECT * FROM STUDENTS;
INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, FEES, DEPT_ID)
VALUES
(11, 'Ishita Roy', 'ishita@gmail.com', 22, 'Female', 25000, 101),
(12, 'Aditya Jain', 'aditya@gmail.com', 24, 'Male', 28000, 102),
(13, 'Neha Kapoor', 'neha@gmail.com', 21, 'Female', 30000, 103);

SELECT * FROM STUDENTS;

INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(1, 'Kiran Reddy', 'kiran@gmail.com', 22, 'Male', 'Hyderabad', 25000, 101);

INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(NULL, 'Divya Sharma', 'divya@gmail.com', 21, 'Female', 'Chennai', 28000, 102);

ALTER TABLE STUDENTS
ADD CONSTRAINT unique_student_email UNIQUE (EMAIL);

INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(14, 'Manoj Kumar', 'aarav@gmail.com', 22, 'Male', 'Pune', 25000, 101);

UPDATE STUDENTS SET EMAIL = 'priya@gmail.com' WHERE STUDENT_ID = 3;

INSERT INTO STUDENTS
(STUDENT_ID, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(16, 'rohit@gmail.com', 22, 'Male', 'Delhi', 25000, 101);
INSERT INTO STUDENTS
(STUDENT_ID, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(16, 'rohit@gmail.com', 22, NULL, 'Delhi', 25000, 101);
INSERT INTO STUDENTS
(STUDENT_ID,STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)VALUES
(11, 'Ishita Roy', 'ishita@gmail.com', 22, 'Female', 25000, 101);

INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(14, 'Rakesh Kumar', 'rakesh@gmail.com', 15, 'Male', 'Chennai', 25000, 101);

INSERT INTO STUDENTS
(STUDENT_ID, STUDENT_NAME, EMAIL, AGE, GENDER, CITY, FEES, DEPT_ID)
VALUES
(15, 'Pooja Sharma', 'pooja@gmail.com', 22, 'Female', 'Mumbai', -5000, 102);