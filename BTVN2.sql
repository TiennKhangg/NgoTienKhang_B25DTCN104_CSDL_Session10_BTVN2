DELIMITER //
CREATE PROCEDURE SeedPatients( )
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City' );
SET i = i + 1;
END WHILE;
END //
DELIMITER ;

CALL SeedPatients();
-- Kết quả in ra gồm : tên đầy đủ, tuổi, địa chỉ
-- Vì phải duyệt 500000 kết quả nên máy chạy chậm
-- Đánh đổi : đổi thời gian duyệt lâu và tốn bộ nhớ tuy nhiên an toàn cleancode