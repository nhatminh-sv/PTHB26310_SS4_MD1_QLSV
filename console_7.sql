CREATE TABLE SinhVien (
      id SERIAL PRIMARY KEY,
      full_name VARCHAR(100),
      gender VARCHAR(10),
      birth_year INT,
      major VARCHAR(100),
      gpa FLOAT
);
INSERT INTO SinhVien (full_name, gender, birth_year, major, gpa) VALUES
                     ('Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.6),
                      ('Lưu Đức Tài', 'Nam', 2004, 'Cơ khí', NULL),
                      ('Võ Thị Thu Hằng', 'Nữ', 2001, 'CNTT', 3.0);
--Thêm sinh viên “Phan Hoàng Nam”, giới tính Nam, sinh năm 2003, ngành CNTT, GPA 3.8
INSERT INTO SinhVien (full_name, gender, birth_year, major, gpa)
VALUES ('Phan Hoàng Nam', 'Nam', 2003, 'CNTT', 3.8);
--Sinh viên “Lê Quốc Cường” vừa cải thiện học lực, cập nhật gpa = 3.4
UPDATE SinhVien
SET gpa = 3.4
WHERE full_name = 'Lê Quốc Cường';
--Xóa tất cả sinh viên có gpa IS NULL
DELETE FROM SinhVien
WHERE gpa IS NULL;
--Hiển thị sinh viên ngành CNTT có gpa >= 3.0, chỉ lấy 3 kết quả đầu tiên
SELECT *
FROM SinhVien
WHERE major = 'CNTT' AND gpa >= 3.0
LIMIT 3;
--Liệt kê danh sách ngành học duy nhất
SELECT DISTINCT major
FROM SinhVien;
--Hiển thị sinh viên ngành CNTT, sắp xếp giảm dần theo GPA, sau đó tăng dần theo tên
SELECT *
FROM SinhVien
WHERE major = 'CNTT'
ORDER BY gpa DESC, full_name ASC;
--Tìm sinh viên có tên bắt đầu bằng “Nguyễn”
SELECT *
FROM SinhVien
WHERE full_name LIKE 'Nguyễn%';
--Hiển thị sinh viên có năm sinh từ 2001 đến 2003
SELECT *
FROM SinhVien
WHERE birth_year BETWEEN 2001 AND 2003;