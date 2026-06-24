-- 6_OY_2_DARS 
-- 1-VAZIFA:

DROP DATABASE IF EXISTS dars1_talabalar_kurslar;
CREATE DATABASE dars1_talabalar_kurslar;
USE dars1_talabalar_kurslar;

-- JADVALLAR

CREATE TABLE talabalar (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    ism          VARCHAR(50)  NOT NULL,
    yosh         INT          NOT NULL,
    shahar       VARCHAR(50)  NOT NULL,
    birth_date   DATE         NOT NULL
);

CREATE TABLE kurslar (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    student_id   INT          NOT NULL,
    kurs_nomi    VARCHAR(50)  NOT NULL,
    baho         INT          NOT NULL,
    FOREIGN KEY (student_id) REFERENCES talabalar(student_id)
);

-- TEST MA'LUMOTLARI

INSERT INTO talabalar (ism, yosh, shahar, birth_date) VALUES
('Shodiyor',   20, 'Toshkent',  '2005-03-12'),
('Aziz',       22, 'Samarqand', '2003-07-01'),
('Sharofat',   19, 'Toshkent',  '2006-01-25'),
('Bekzod',     21, 'Buxoro',    '2004-11-09'),
('Gulnoza',    23, 'Toshkent',  '2002-05-17'),
('Shahnoza',   20, 'Andijon',   '2005-09-30'),
('Jasur',      24, 'Toshkent',  '2001-12-02'),
('Madina',     18, 'Namangan',  '2007-04-14'),
('Sherzod',    25, 'Toshkent',  '2000-08-08'),
('Dilnoza',    19, 'Samarqand', '2006-06-06'),
('Sardor',     21, 'Toshkent',  '2004-02-20'),
('Shirin',     20, 'Farg`ona',  '2005-10-10');

INSERT INTO kurslar (student_id, kurs_nomi, baho) VALUES
(1,  'Matematika', 85),
(1,  'Fizika',     90),
(2,  'Matematika', 78),
(3,  'Ingliz tili', 95),
(4,  'Matematika', 60),
(5,  'Fizika',     88),
(6,  'Ingliz tili', 70),
(7,  'Matematika', 92),
(8,  'Fizika',     55),
(9,  'Ingliz tili', 81),
(10, 'Matematika', 75),
(11, 'Fizika',     99),
(12, 'Ingliz tili', 65),
(2,  'Fizika',     82),
(5,  'Ingliz tili', 91);


-- 1. INDEX: 
CREATE INDEX idx_student_id ON talabalar(student_id);

-- TEKSHIRISH:
SHOW INDEX FROM talabalar;


-- 2. ORDER BY: 
SELECT t.ism, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
ORDER BY k.baho DESC;

SELECT t.ism, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
ORDER BY k.baho ASC;


-- 3. OFFSET va LIMIT: 
SELECT *
FROM talabalar
ORDER BY student_id
LIMIT 10 OFFSET 4;


-- 4. GROUP BY: 
SELECT shahar, COUNT(*) AS talabalar_soni
FROM talabalar
GROUP BY shahar;


-- 5. AS: 
SELECT ism, birth_date AS tug_ilgan_sana
FROM talabalar;


-- 6. UNION:
SELECT t.ism, k.kurs_nomi
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE k.kurs_nomi = 'Matematika'

UNION

SELECT t.ism, k.kurs_nomi
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE k.kurs_nomi = 'Fizika';


-- 7. HAVING: 
SELECT kurs_nomi, AVG(baho) AS ortacha_baho
FROM kurslar
GROUP BY kurs_nomi
HAVING AVG(baho) > 80;


-- 9. BETWEEN, OR, AND: 
SELECT t.ism, t.shahar, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE (k.baho BETWEEN 70 AND 90)
   OR (t.shahar = 'Toshkent');


-- 10. LIKE: 
SELECT *
FROM talabalar
WHERE ism LIKE 'sh%'
   OR ism LIKE '%sh';



-- 2-VAZIFA:

DROP DATABASE IF EXISTS dars2_talaba_oqituvchi;
CREATE DATABASE dars2_talaba_oqituvchi;
USE dars2_talaba_oqituvchi;

-- JADVALLAR

CREATE TABLE talabalar (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    ism          VARCHAR(50) NOT NULL,
    yosh         INT         NOT NULL,
    shahar       VARCHAR(50) NOT NULL
);

CREATE TABLE oqituvchilar (
    teacher_id   INT PRIMARY KEY AUTO_INCREMENT,
    ism          VARCHAR(50) NOT NULL,
    shahar       VARCHAR(50) NOT NULL
);

CREATE TABLE kurslar (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    kurs_nomi    VARCHAR(50) NOT NULL,
    teacher_id   INT NOT NULL,
    student_id   INT NOT NULL,
    baho         INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES oqituvchilar(teacher_id),
    FOREIGN KEY (student_id) REFERENCES talabalar(student_id)
);


INSERT INTO talabalar (ism, yosh, shahar) VALUES
('Aziz',      19, 'Toshkent'),
('Shavkat',   22, 'Samarqand'),
('Dilnoza',   20, 'Xorazm'),
('Sardor',    24, 'Toshkent'),
('Mohira',    18, 'Buxoro'),
('Shoira',    21, 'Samarqand'),
('Bekzod',    23, 'Andijon'),
('Sevara',    20, 'Xorazm'),
('Jamshid',   25, 'Toshkent'),
('Shahzoda',  19, 'Namangan'),
('Shaxlo',    22, 'Toshkent'),
('Gulnoro',   20, 'Samarqand');

INSERT INTO oqituvchilar (ism, shahar) VALUES
('Rustam',    'Toshkent'),
('Sobir',     'Samarqand'),
('Roziya',    'Buxoro'),
('Ravshan',   'Andijon'),
('Karim',     'Toshkent'),
('Robiya',    'Xorazm');

INSERT INTO kurslar (kurs_nomi, teacher_id, student_id, baho) VALUES
('Matematika', 1, 1, 88),
('Matematika', 1, 2, 92),
('Fizika',     2, 3, 79),
('Fizika',     2, 4, 95),
('Kimyo',      3, 5, 60),
('Kimyo',      3, 6, 85),
('Biologiya',  4, 7, 90),
('Biologiya',  4, 8, 99),
('Tarix',      5, 9, 70),
('Tarix',      5, 10, 65),
('Matematika', 1, 3, 91),
('Fizika',     2, 5, 87);


-- 1. INDEX: 
CREATE INDEX idx_student_id ON talabalar(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);

-- TEKSHIRISH:
SHOW INDEX FROM talabalar;
SHOW INDEX FROM oqituvchilar;



SELECT kurs_nomi, ism, baho
FROM (
    SELECT
        k.kurs_nomi,
        t.ism,
        k.baho,
        ROW_NUMBER() OVER (PARTITION BY k.kurs_nomi ORDER BY k.baho DESC) AS o_rin
    FROM kurslar k
    JOIN talabalar t ON k.student_id = t.student_id
) AS reyting
WHERE o_rin <= 10
ORDER BY kurs_nomi, baho DESC;


-- 3. GROUP BY va HAVING: 
SELECT t.ism AS talaba_ismi, AVG(k.baho) AS ortacha_baho
FROM kurslar k
JOIN talabalar t ON k.student_id = t.student_id
GROUP BY t.student_id, t.ism
HAVING AVG(k.baho) > 85;


-- 4. UNION va AS: 
SELECT ism, shahar, 'talaba' AS shaxs_turi
FROM talabalar

UNION

SELECT ism, shahar, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;


-- 5. BETWEEN, OR, AND:
FROM talabalar
WHERE (yosh BETWEEN 18 AND 25)
   OR (shahar = 'Samarqand' OR shahar = 'Xorazm');


-- 6. LIKE: 
SELECT *
FROM talabalar
WHERE ism LIKE '%o';

-- 6. LIKE: 
FROM oqituvchilar
WHERE ism LIKE 'r%';


-- 7. OFFSET va LIMIT: 
SELECT *
FROM oqituvchilar
ORDER BY teacher_id
LIMIT 5 OFFSET 19;
-- 1. INDEX: 
CREATE INDEX idx_student_id ON talabalar(student_id);

-- TEKSHIRISH:
SHOW INDEX FROM talabalar;


-- 2. ORDER BY
SELECT t.ism, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
ORDER BY k.baho DESC;

SELECT t.ism, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
ORDER BY k.baho ASC;


-- 3. OFFSET va LIMIT:
SELECT *
FROM talabalar
ORDER BY student_id
LIMIT 10 OFFSET 4;


-- 4. GROUP BY
SELECT shahar, COUNT(*) AS talabalar_soni
FROM talabalar
GROUP BY shahar;


-- 5. AS:
SELECT ism, birth_date AS tug_ilgan_sana
FROM talabalar;


-- 6. UNION:
SELECT t.ism, k.kurs_nomi
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE k.kurs_nomi = 'Matematika'

UNION

SELECT t.ism, k.kurs_nomi
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE k.kurs_nomi = 'Fizika';


-- 7. HAVING: 
SELECT kurs_nomi, AVG(baho) AS ortacha_baho
FROM kurslar
GROUP BY kurs_nomi
HAVING AVG(baho) > 80;


-- 9. BETWEEN
SELECT t.ism, t.shahar, k.kurs_nomi, k.baho
FROM talabalar t
JOIN kurslar k ON t.student_id = k.student_id
WHERE (k.baho BETWEEN 70 AND 90)
OR (t.shahar = 'Toshkent');

-- 10. LIKE:
SELECT *
FROM talabalar
WHERE ism LIKE 'sh%'
OR ism LIKE '%sh';

-- 2-VAZIFA

DROP DATABASE IF EXISTS dars2_talaba_oqituvchi;
CREATE DATABASE dars2_talaba_oqituvchi;
USE dars2_talaba_oqituvchi;

-- JADVALLAR

CREATE TABLE talabalar (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    ism          VARCHAR(50) NOT NULL,
    yosh         INT         NOT NULL,
    shahar       VARCHAR(50) NOT NULL
);

CREATE TABLE oqituvchilar (
    teacher_id   INT PRIMARY KEY AUTO_INCREMENT,
    ism          VARCHAR(50) NOT NULL,
    shahar       VARCHAR(50) NOT NULL
);

CREATE TABLE kurslar (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    kurs_nomi    VARCHAR(50) NOT NULL,
    teacher_id   INT NOT NULL,
    student_id   INT NOT NULL,
    baho         INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES oqituvchilar(teacher_id),
    FOREIGN KEY (student_id) REFERENCES talabalar(student_id)
);

-- TEST MA'LUMOTLARI 
INSERT INTO talabalar (ism, yosh, shahar) VALUES
('Aziz',      19, 'Toshkent'),
('Shavkat',   22, 'Samarqand'),
('Dilnoza',   20, 'Xorazm'),
('Sardor',    24, 'Toshkent'),
('Mohira',    18, 'Buxoro'),
('Shoira',    21, 'Samarqand'),
('Bekzod',    23, 'Andijon'),
('Sevara',    20, 'Xorazm'),
('Jamshid',   25, 'Toshkent'),
('Shahzoda',  19, 'Namangan'),
('Shaxlo',    22, 'Toshkent'),
('Gulnoro',   20, 'Samarqand');

INSERT INTO oqituvchilar (ism, shahar) VALUES
('Rustam',    'Toshkent'),
('Sobir',     'Samarqand'),
('Roziya',    'Buxoro'),
('Ravshan',   'Andijon'),
('Karim',     'Toshkent'),
('Robiya',    'Xorazm');

INSERT INTO kurslar (kurs_nomi, teacher_id, student_id, baho) VALUES
('Matematika', 1, 1, 88),
('Matematika', 1, 2, 92),
('Fizika',     2, 3, 79),
('Fizika',     2, 4, 95),
('Kimyo',      3, 5, 60),
('Kimyo',      3, 6, 85),
('Biologiya',  4, 7, 90),
('Biologiya',  4, 8, 99),
('Tarix',      5, 9, 70),
('Tarix',      5, 10, 65),
('Matematika', 1, 3, 91),
('Fizika',     2, 5, 87);


-- 1. INDEX: student_id va teacher_id ustunlarini indekslash
CREATE INDEX idx_student_id ON talabalar(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);

-- TEKSHIRISH:
SHOW INDEX FROM talabalar;
SHOW INDEX FROM oqituvchilar;

-- 2. 
SELECT kurs_nomi, ism, baho
FROM (
    SELECT
        k.kurs_nomi,
        t.ism,
        k.baho,
        ROW_NUMBER() OVER (PARTITION BY k.kurs_nomi ORDER BY k.baho DESC) AS o_rin
    FROM kurslar k
    JOIN talabalar t ON k.student_id = t.student_id
) AS reyting
WHERE o_rin <= 10
ORDER BY kurs_nomi, baho DESC;

-- 3.
SELECT t.ism AS talaba_ismi, AVG(k.baho) AS ortacha_baho
FROM kurslar k
JOIN talabalar t ON k.student_id = t.student_id
GROUP BY t.student_id, t.ism
HAVING AVG(k.baho) > 85;

-- 4.
SELECT ism, shahar, 'talaba' AS shaxs_turi
FROM talabalar

UNION

SELECT ism, shahar, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;

-- 5.
SELECT *
FROM talabalar
WHERE (yosh BETWEEN 18 AND 25)
OR (shahar = 'Samarqand' OR shahar = 'Xorazm');

-- 6. LIKE: 
SELECT *
FROM talabalar
WHERE ism LIKE '%o';

-- 6. 
SELECT *
FROM oqituvchilar
WHERE ism LIKE 'r%';

-- 7. 
SELECT *
FROM oqituvchilar
ORDER BY teacher_id
LIMIT 5 OFFSET 19;