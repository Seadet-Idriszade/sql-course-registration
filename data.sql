INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu');

INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',   1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva',   2),
(4, 'F. Quliyev',   3),
(5, 'K. Rzayev',    4),
(6, 'G. Əhmədova',  3);

INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS310',   'Maşın öyrənməsi',         4, 1, 2),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('MATH301', 'Ehtimal nəzəriyyəsi',     4, 2, 3),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 4),
('ECON220', 'Makroiqtisadiyyat',       3, 3, 6),
('PHYS101', 'Ümumi fizika',            4, 4, 5),
('PHYS210', 'Mexanika',                3, 4, 5),
('CS401',   'Süni intellekt',          5, 1, 1);

INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',  'aysel@uni.edu'),
('S102', 'Tural Kərimov',    'tural@uni.edu'),
('S103', 'Leyla Hüseynova',  'leyla@uni.edu'),
('S104', 'Elvin Əliyev',     'elvin@uni.edu'),
('S105', 'Nigar Hacıyeva',   'nigar@uni.edu'),
('S106', 'Rəşad Nəsirov',    'resad@uni.edu'),
('S107', 'Səbinə Qasımova',  'sebine@uni.edu'),
('S108', 'Orxan Məhərrəmov', 'orxan@uni.edu'),
('S109', 'Günel Əsgərova',   'gunel@uni.edu'),
('S110', 'Kamran Vəliyev',   'kamran@uni.edu'),
('S111', 'Fidan Rüstəmova',  'fidan@uni.edu'),
('S112', 'Murad Cəfərov',    'murad@uni.edu'),
('S113', 'Ülviyyə Səfərova', 'ulviyye@uni.edu'),
('S114', 'Emil Abdullayev',  'emil@uni.edu'),
('S115', 'Zaur Hüseynov',    'zaur@uni.edu');

INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-555-1010'),
('S105', '055-777-2020'), ('S105', '070-777-2021'),
('S106', '051-888-3030'),
('S107', '077-999-4040'),
('S108', '050-123-5050'),
('S109', '055-234-6060'), ('S109', '051-234-6061'),
('S110', '070-345-7070'),
('S111', '077-456-8080'),
('S112', '050-567-9090'),
('S113', '055-678-1111'),
('S114', '051-789-2222'),
('S115', '070-890-3333');

INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S103', 'ECON110', 'Yaz 2026', 82),
('S102', 'CS101',   'Yaz 2026', 52),
('S108', 'PHYS101', 'Yaz 2026', 49),
('S110', 'ECON110', 'Yaz 2026', 64);

INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'PHYS101', 'Payız 2026', 74),

('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S102', 'MATH201', 'Payız 2026', 70),
('S102', 'ECON110', 'Payız 2026', 60),

('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'ECON220', 'Payız 2026', 87),
('S103', 'CS101',   'Payız 2026', 80),

('S104', 'CS101',   'Payız 2026', 72),
('S104', 'CS205',   'Payız 2026', 68),
('S104', 'CS310',   'Payız 2026', 77),
('S104', 'MATH301', 'Payız 2026', 81),
('S104', 'PHYS101', 'Payız 2026', 69),

('S105', 'CS101',   'Payız 2026', 94),
('S105', 'CS205',   'Payız 2026', 96),
('S105', 'CS310',   'Payız 2026', 92),

('S106', 'MATH201', 'Payız 2026', 58),
('S106', 'MATH301', 'Payız 2026', 63),
('S106', 'ECON110', 'Payız 2026', 71),

('S107', 'ECON110', 'Payız 2026', 89),
('S107', 'ECON220', 'Payız 2026', 91),

('S108', 'PHYS101', 'Payız 2026', 66),
('S108', 'MATH201', 'Payız 2026', 74),

('S109', 'CS101',   'Payız 2026', 83),
('S109', 'CS310',   'Payız 2026', 79),
('S109', 'MATH301', 'Payız 2026', 88),

('S110', 'ECON220', 'Payız 2026', 76),
('S110', 'ECON110', 'Payız 2026', 69),

('S111', 'CS205',   'Payız 2026', 90),
('S111', 'CS310',   'Payız 2026', 85),
('S111', 'MATH201', 'Payız 2026', 92),
('S111', 'MATH301', 'Payız 2026', 94),

('S112', 'PHYS101', 'Payız 2026', 55),
('S112', 'CS101',   'Payız 2026', 61),

('S113', 'ECON110', 'Payız 2026', 97),
('S113', 'ECON220', 'Payız 2026', 93),
('S113', 'MATH201', 'Payız 2026', 86),

('S114', 'CS205',   'Payız 2026', 73),
('S114', 'PHYS101', 'Payız 2026', 80);
