-- Q1: Bütün tələbələri ada görə sıralayın (A -> Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4;

-- Q3: Adı verilmiş hərflə başlayan tələbələri tapın (LIKE istifadə edin).
SELECT student_id, full_name, email
FROM students
WHERE full_name LIKE 'A%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.full_name, c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code, c.course_title, i.instructor_name, d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla (LEFT JOIN + GROUP BY).
SELECT c.course_code, c.course_title, COUNT(e.enrollment_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code, c.course_title, ROUND(AVG(e.grade), 2) AS avg_grade, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(e.enrollment_id) >= 3;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id, s.full_name, COUNT(e.course_code) AS course_count
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.course_code) > 3;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS student_avg_grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (
    SELECT AVG(grade)
    FROM enrollments
    WHERE grade IS NOT NULL
);

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_id, s.full_name, COALESCE(SUM(c.credits), 0) AS total_credits
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC;

-- Q11: UPDATE: qiymət səhv daxil edilib — bir tələbənin bir kursdakı qiymətini dəyişin.
UPDATE enrollments
SET grade = 94
WHERE student_id = 'S2026001'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12: DELETE: tələbə kursdan çıxır — həmin bir qeydiyyatı silin.
DELETE FROM enrollments
WHERE student_id = 'S2026001'
  AND course_code = 'MATH201'
  AND semester = 'Payız 2026';