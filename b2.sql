CREATE DATABASE ss3_b2;
USE ss3_b2;

CREATE TABLE shippers (
    shipperid INT PRIMARY KEY AUTO_INCREMENT,
    shippername VARCHAR(255),
    phone VARCHAR(20)
);

INSERT INTO shippers (shippername, phone)
VALUES ('giao hàng nhanh', '0901234567');

INSERT INTO shippers (shippername, phone)
VALUES ('viettel post', '0987654321');

-- Lỗi 1: Sai cú pháp chuỗi (thiếu/đặt sai dấu nháy)
-- ('Giao Hàng Nhanh, '0901234567')
-- Chuỗi 'Giao Hàng Nhanh bị mở dấu nháy nhưng không đóng đúng cách
-- Dẫn đến SQL hiểu sai cấu trúc -> Syntax Error
-- Cách đúng: mỗi giá trị chuỗi phải nằm trong một cặp nháy đơn hoàn chỉnh
-- 'Giao Hàng Nhanh', '0901234567'

-- Lỗi 2: Thiếu danh sách cột khi INSERT (dẫn đến NULL sai lệch)
-- INSERT INTO SHIPPERS
-- VALUES ('Viettel Post');
-- Bảng có 3 cột:
-- ShipperID (tự tăng)
-- ShipperName
-- Phone
-- Nhưng chỉ truyền 1 giá trị
-- SQL sẽ:
-- Gán ShipperName = 'Viettel Post'
-- Phone = NULL (do không có dữ liệu)
-- hoặc lỗi tùy DBMS / cấu hình
-- Đây là lỗi thiếu mapping cột dữ liệu, dễ gây NULL không mong muốn