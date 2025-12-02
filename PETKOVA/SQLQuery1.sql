CREATE DATABASE STUDENTSV2


CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    grade INT
);

INSERT INTO Students VALUES
(6, 'Maria Petrova', 'm.petrova@efxgfxgxgfxxample.com', 'Sofia',6),
(7, 'Ivan Ivanov', 'ivan_ivanov@exaimple.com', 'Plovdiv',7),
(8, 'Georgi Stoyanov', 'geo.stoyanov@excgample.com', 'Varna',8),
(9, 'Petya Georgieva', 'p.georgieva@examjple.com', 'Sofia',6),
(10, 'Hristo Kolev', 'kolev.h@exampguyule.com', 'Burgas',7);

-- 16. Създай колона login във формат:
--     m.petrova5
--     (първа буква от името + „.“ + фамилия + клас)


SELECT 
    full_name,
    LOWER(
        LEFT(full_name, 1) + 
        '.' +
        SUBSTRING(full_name, CHARINDEX(' ', full_name) + 1, LEN(full_name)) +
        CAST(grade AS VARCHAR)
    ) AS login2
FROM Students;