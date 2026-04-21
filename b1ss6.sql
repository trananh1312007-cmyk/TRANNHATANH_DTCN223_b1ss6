CREATE DATABASE supermarket;
USE supermarket;

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100),
    total_price DECIMAL(12,2),
    status VARCHAR(50)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Da Nang', 2000000, 'COMPLETED'),
('Da Nang', 3000000, 'COMPLETED'),
('Nha Trang', 1500000, 'COMPLETED'),
('Nha Trang', 1500000, 'CANCELED'),
('Ha Noi', 0, 'COMPLETED'),
('Ho Chi Minh', 5000000, 'COMPLETED');


--  LỖI: dùng SUM() trong WHERE → SAI
-- Vì WHERE chạy trước GROUP BY → chưa có SUM
-- SỬA: chuyển điều kiện SUM sang HAVING

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city                
HAVING SUM(total_price) > 0; 

-- Xem toàn bộ dữ liệu
SELECT * FROM Bookings;

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

