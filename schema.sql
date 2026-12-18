DROP TABLE IF EXISTS enrollments    CASCADE;
DROP TABLE IF EXISTS student_phones CASCADE;
DROP TABLE IF EXISTS courses        CASCADE;
DROP TABLE IF EXISTS instructors    CASCADE;
DROP TABLE IF EXISTS students       CASCADE;
DROP TABLE IF EXISTS departments    CASCADE;

CREATE TABLE departments (
    dept_id    INT          PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

CREATE TABLE instructors (
    instructor_id INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT          NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    credits       INT          NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE
);

-- composite PK: same student cannot enroll in the same course twice in one semester
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT,
    PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id)  REFERENCES students (student_id),
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
);
