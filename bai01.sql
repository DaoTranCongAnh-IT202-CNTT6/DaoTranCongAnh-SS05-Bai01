CREATE DATABASE ss04_bai01;
USE ss04_bai01;

CREATE TABLE restaurants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    district VARCHAR(50) NOT NULL,
    rating DECIMAL(2,1) NOT NULL CHECK (rating BETWEEN 0 AND 5),
    is_open BOOLEAN DEFAULT TRUE
);

INSERT INTO restaurants (name, district, rating, is_open) VALUES

('Bún Bò Huế 24H', 'Quận 1', 4.5, TRUE),
('Cơm Tấm Sài Gòn', 'Quận 1', 3.8, TRUE),
('Phở Thìn', 'Quận 1', 2.9, TRUE),
('Nhà Hàng Sushi Tokyo', 'Quận 1', 4.7, TRUE),
('Quán Nhậu Bình Dân', 'Quận 1', 2.5, TRUE),


('Bánh Mì Chảo 3 Ngon', 'Quận 3', 4.2, TRUE),
('Lẩu Thái 456', 'Quận 3', 3.5, TRUE),
('Gà Rán Five Star', 'Quận 3', 4.6, TRUE),
('Quán Ốc Đêm', 'Quận 3', 2.8, TRUE),


('Highlands Coffee', 'Quận 5', 4.3, TRUE),
('Lotteria', 'Quận 7', 3.9, TRUE),
('Pizza Company', 'Bình Thạnh', 4.1, TRUE),
('Quán Chay An Lạc', 'Phú Nhuận', 4.8, TRUE);

-- Phương án giải quyết
SELECT * 
FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0