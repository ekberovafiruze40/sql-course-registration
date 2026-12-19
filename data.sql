-- 1. Fakültələr (4 ədəd)
INSERT INTO departments (dept_name, dept_building) VALUES
('Kompüter Elmləri', 'Korpus A'),
('Riyaziyyat', 'Korpus B'),
('Biznes və İdarəetmə', 'Korpus C'),
('Fizika', 'Korpus D');

-- 2. Müəllimlər (6 ədəd)
INSERT INTO instructors (instructor_name, dept_id) VALUES
('Dr. Rəşad Məmmədov', 1),
('Prof. Leyla Həsənova', 1),
('Dr. Kamran Əliyev', 2),
('Dos. Aynur Hüseynova', 3),
('Dr. Elvin Quliyev', 4),
('Dr. Günel Rzayeva', 1);

-- 3. Tələbələr (15 ədəd)
INSERT INTO students (student_id, full_name, email) VALUES
('S2026001', 'Əli Məmmədli', 'ali.mammadli@uni.edu'),
('S2026002', 'Aysel Kərimova', 'aysel.karimova@uni.edu'),
('S2026003', 'Murad Əliyev', 'murad.aliyev@uni.edu'),
('S2026004', 'Zəhra Həsənli', 'zahra.hasanli@uni.edu'),
('S2026005', 'Tural Qasımov', 'tural.qasimov@uni.edu'),
('S2026006', 'Fidan Babayeva', 'fidan.babayeva@uni.edu'),
('S2026007', 'Orxan Nəcəfov', 'orkhan.najafov@uni.edu'),
('S2026008', 'Ləman Vəliyeva', 'laman.valiyeva@uni.edu'),
('S2026009', 'Nicat İbrahimov', 'nijat.ibrahimov@uni.edu'),
('S2026010', 'Səbinə Cəfərova', 'sabina.jafarova@uni.edu'),
('S2026011', 'Emin Mustafayev', 'emin.mustafayev@uni.edu'),
('S2026012', 'Nəzrin Sultanova', 'nazrin.sultanova@uni.edu'),
('S2026013', 'Rauf Sadıqov', 'rauf.sadiqov@uni.edu'),
('S2026014', 'Ayan Tağıyeva', 'ayan.taghiyeva@uni.edu'),
('S2026015', 'Nigar Abbasova', 'nigar.abbasova@uni.edu');

-- 4. Tələbə telefonları (bəzi tələbələrdə birdən çox nömrə var)
INSERT INTO student_phones (student_id, phone_number) VALUES
('S2026001', '+994501112233'),
('S2026001', '+994551112234'),
('S2026002', '+994502223344'),
('S2026003', '+994703334455'),
('S2026003', '+994503334456'),
('S2026004', '+994514445566'),
('S2026005', '+994505556677'),
('S2026006', '+994556667788'),
('S2026007', '+994507778899'),
('S2026008', '+994708889900'),
('S2026009', '+994509990011'),
('S2026010', '+994551010101'),
('S2026011', '+994501212121'),
('S2026012', '+994701313131'),
('S2026013', '+994501414141'),
('S2026014', '+994551515151');

-- 5. Kurslar (10 ədəd; MATH102 qəsdən boş qalacaq)
INSERT INTO courses (course_code, course_title, credits, dept_id, instructor_id) VALUES
('CS101', 'Proqramlaşdırmanın Əsasları', 6, 1, 1),
('CS201', 'Verilənlər Bazaları', 5, 1, 2),
('CS301', 'Alqoritmlər və Strukturlar', 6, 1, 6),
('CS305', 'Kompüter Şəbəkələri', 4, 1, 1),
('MATH101', 'Riyazi Analiz I', 6, 2, 3),
('MATH102', 'Xətti Cəbr', 4, 2, 3),
('BUS101', 'İqtisadiyyata Giriş', 4, 3, 4),
('BUS202', 'Layihələrin İdarə Edilməsi', 3, 3, 4),
('PHYS101', 'Ümumi Fizika I', 5, 4, 5),
('PHYS201', 'Elektromaqnetizm', 4, 4, 5);

-- 6. Qeydiyyatlar (42 ədəd; 2 semestr, təkrarlanan kurslar və 3+-dən çox kurs götürən tələbələr)
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
-- Payız 2026 (S2026001 və S2026002 hərəsi 4 kurs götürür)
('S2026001', 'CS101', 'Payız 2026', 92),
('S2026001', 'CS201', 'Payız 2026', 88),
('S2026001', 'CS301', 'Payız 2026', 95),
('S2026001', 'MATH101', 'Payız 2026', 84),

('S2026002', 'CS201', 'Payız 2026', 91),
('S2026002', 'CS305', 'Payız 2026', 86),
('S2026002', 'BUS101', 'Payız 2026', 89),
('S2026002', 'PHYS101', 'Payız 2026', 78),

('S2026003', 'CS101', 'Payız 2026', 76),
('S2026003', 'CS201', 'Payız 2026', 82),
('S2026003', 'BUS202', 'Payız 2026', 90),

('S2026004', 'CS201', 'Payız 2026', 94),
('S2026004', 'CS301', 'Payız 2026', 87),
('S2026004', 'MATH101', 'Payız 2026', 81),

('S2026005', 'CS101', 'Payız 2026', 73),
('S2026005', 'PHYS101', 'Payız 2026', 68),
('S2026005', 'BUS101', 'Payız 2026', 85),

('S2026006', 'CS201', 'Payız 2026', 96),
('S2026006', 'CS305', 'Payız 2026', 83),

('S2026007', 'MATH101', 'Payız 2026', 79),
('S2026007', 'PHYS201', 'Payız 2026', 88),

('S2026008', 'BUS101', 'Payız 2026', 91),
('S2026008', 'BUS202', 'Payız 2026', 86),

('S2026009', 'CS101', 'Payız 2026', 64),
('S2026009', 'CS301', 'Payız 2026', 77),

('S2026010', 'PHYS101', 'Payız 2026', 85),
('S2026010', 'PHYS201', 'Payız 2026', 80),

('S2026011', 'CS201', 'Payız 2026', 89),
('S2026012', 'BUS101', 'Payız 2026', 93),
('S2026013', 'CS305', 'Payız 2026', 74),
('S2026014', 'MATH101', 'Payız 2026', 90),

-- Yaz 2026 (eyni kursun başqa semestrdə götürülməsi nümunələri ilə)
('S2026001', 'CS101', 'Yaz 2026', 71),
('S2026002', 'MATH101', 'Yaz 2026', 82),
('S2026003', 'CS101', 'Yaz 2026', 62),
('S2026004', 'BUS101', 'Yaz 2026', 88),
('S2026005', 'PHYS101', 'Yaz 2026', 58),
('S2026006', 'CS101', 'Yaz 2026', 91),
('S2026007', 'MATH101', 'Yaz 2026', 75),
('S2026008', 'CS201', 'Yaz 2026', 84),
('S2026009', 'BUS202', 'Yaz 2026', 79),
('S2026010', 'PHYS101', 'Yaz 2026', 72),
('S2026011', 'CS301', 'Yaz 2026', 86);