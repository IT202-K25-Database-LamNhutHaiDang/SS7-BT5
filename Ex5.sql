CREATE DATABASE IF NOT EXISTS course_platform;
USE course_platform;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO Courses (id, title, price) VALUES
(1, 'SQL Basics', 300000),
(2, 'Advanced MySQL', 500000),
(3, 'System Design', 800000),
(4, 'Data Structures', 450000),
(5, 'AI Fundamentals', 700000);

/* =========================================================
   4. GIẢI THÍCH KIẾN TRÚC: SCALAR SUBQUERY TRONG SELECT
   =========================================================

   Scalar Subquery = truy vấn con trả về 1 giá trị duy nhất
*/

/* =========================================================
   5. TRUY VẤN CHÍNH (PRICE DIFFERENCE)
   ========================================================= */

SELECT
    c.title,
    c.price,

    /* Scalar Subquery:
       - Tính trung bình toàn bộ bảng 1 lần
       - Sau đó áp vào từng dòng
    */
    (c.price - (SELECT AVG(price) FROM Courses)) AS Price_Difference

FROM Courses c;

/* =========================================================
   6. CƠ CHẾ HOẠT ĐỘNG (TECH LEAD VIEW)
   =========================================================

   Bước 1:
   SELECT AVG(price) FROM Courses
   => trả về 1 giá trị duy nhất (vd: 550000)

   Bước 2:
   Với từng row:
   - SQL engine gắn giá trị đó vào từng dòng
   - tính:
       price - avg_price

   Kết quả:
   - Vẫn giữ từng course
   - Vẫn có global benchmark

*/

/* =========================================================
   7. TẠI SAO KHÔNG DÙNG GROUP BY?
   =========================================================

   Nếu dùng:
   SELECT title, price, AVG(price)
   FROM Courses
   GROUP BY title, price;

   => sai về mặt ý nghĩa:
   - AVG(price) lúc này = chính giá từng dòng
   - hoặc gây aggregation sai logic
   - hoặc làm mất mục tiêu "toàn bộ hệ thống"

   ========================================================= */