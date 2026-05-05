CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(200),
    Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(200),
    Date DATE
);

-- Dữ liệu mẫu
INSERT INTO Records_North VALUES 
(1, 'Nguyễn Văn A', 'Cảm cúm', '2026-05-01'),
(2, 'Trần Thị B', 'Đau dạ dày', '2026-05-02');

INSERT INTO Records_South VALUES 
(1, 'Nguyễn Văn A', 'Viêm họng', '2026-05-03'),
(3, 'Lê Văn C', 'Gãy tay', '2026-05-04');

CREATE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Date, 'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT Record_ID, Patient_Name, Diagnosis, Date, 'South' AS Branch_Name
FROM Records_South;

SELECT * FROM National_Record_View;
-- 4. Xử lý xung đột (trùng Record_ID)
-- Nếu một bệnh nhân có cùng Record_ID ở cả hai chi nhánh (như ví dụ trên với ID = 1), UNION ALL vẫn hiển thị cả hai bản ghi.

-- Không mất dữ liệu, vì UNION ALL không loại bỏ trùng lặp.

-- Nếu dùng UNION (không có ALL), SQL sẽ loại bỏ bản ghi trùng lặp (theo toàn bộ dòng). Nếu hai bản ghi giống hệt nhau, một bản sẽ bị bỏ → có thể gây mất dữ liệu