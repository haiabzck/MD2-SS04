CREATE DATABASE md_ss04;
USE md_ss04;

CREATE TABLE students(
	stu_id VARCHAR(15) PRIMARY KEY NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    birth_date DATE NOT NULL,
    gender VARCHAR(15) NOT NULL,
    email VARCHAR(150)
);
-- EX01
INSERT INTO students(stu_id,full_name,birth_date,gender,email)
VALUE("SV001","NGUYEN VAN A","2000-01-01","Nam","abc@gmail.com"),
		("SV002","NGUYEN THI B","2003-01-01","NU","abc1@gmail.com"),
        ("SV003","NGUYEN VAN C","2002-01-01","Nam",NULL),
        ("SV004","NGUYEN THI D","2004-01-01","NU","abc3@gmail.com"),
        ("SV005","NGUYEN VAN E","2005-01-01","Nam","abc2@gmail.com");

SELECT * FROM students;
SELECT stu_id,full_name,email FROM students;

-- EX02
UPDATE students SET email="acbd@gmail.com" WHERE email=NULL;
SELECT * FROM students;

UPDATE students SET gender="NU" WHERE stu_id="SV005";
SELECT * FROM students;

DELETE FROM students WHERE stu_id="SV003";
SELECT * FROM students;

-- EX03
SELECT * FROM students WHERE YEAR(birth_date) BETWEEN 2003 AND 2005;
SELECT * FROM students WHERE gender="NU" OR gender="NAM";
SELECT * FROM students WHERE stu_id IN ("SV001", "SV004", "SV005");
SELECT stu_id FROM students;
SELECT full_name FROM students;
SELECT birth_date FROM students;

-- EX04
SELECT * FROM students WHERE email IS NULL;
SELECT * FROM students WHERE email IS NOT NULL;
SELECT * FROM students WHERE full_name LIKE "Ng%";
SELECT * FROM students WHERE NOT gender="NAM";