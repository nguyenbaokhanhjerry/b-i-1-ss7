-- Phân tích
-- Toán tử "=" chỉ so sánh với 1 giá trị duy nhất
-- Nhưng subquery (SELECT price FROM Courses WHERE instructor_id = 5)
-- trả về nhiều dòng (nhiều giá khác nhau)
-- -> "=" không xử lý được nhiều giá trị -> lỗi "Subquery returns more than 1 row"

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,2),
    instructor_id INT
);

INSERT INTO Courses (course_id, title, price, instructor_id) VALUES
(1, 'SQL Cơ bản', 500000, 5),
(2, 'SQL Nâng cao', 700000, 5),
(3, 'Python Cơ bản', 500000, 2),
(4, 'Java Cơ bản', 300000, 3),
(5, 'Data Analysis', 700000, 4),
(6, 'Web Development', 900000, 6);

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);