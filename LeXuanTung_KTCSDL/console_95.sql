CREATE SCHEMA CSDL3;
SET SEARCH_PATH TO CSDL3;

CREATE TABLE Customer(
                         customer_id VARCHAR(5) PRIMARY KEY NOT NULL ,
                         customer_full_name VARCHAR(100) NOT NULL ,
                         customer_email VARCHAR(100) UNIQUE NOT NULL ,
                         customer_phone VARCHAR(15) NOT NULL ,
                         customer_address VARCHAR(255) NOT NULL
);
CREATE TABLE Room(
                     room_id VARCHAR(5)PRIMARY KEY NOT NULL ,
                     room_type VARCHAR(50)NOT NULL ,
                     room_price DECIMAL(10,2)NOT NULL ,
                     room_status VARCHAR(20) NOT NULL ,
                     room_area INT NOT NULL
);
CREATE TABLE Booking(
                        booking_id SERIAL PRIMARY KEY NOT NULL ,
                        customer_id VARCHAR(5) NOT NULL ,
                        room_id VARCHAR(5) NOT NULL REFERENCES Room(room_id),
                        check_in_date DATE NOT NULL ,
                        check_out_date DATE NOT NULL ,
                        total_amount DECIMAL(10,2),
                        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)

);
CREATE TABLE Payment(
                        payment_id SERIAL PRIMARY KEY NOT NULL ,
                        booking_id INT NOT NULL ,
                        payment_method VARCHAR(50) NOT NULL ,
                        payment_date DATE NOT NULL ,
                        payment_amount DECIMAL(10,2),
                        FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
INSERT INTO Customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
VALUES ('C001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
       ('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
       ('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
       ('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
       ('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam');
INSERT INTO Room(room_id, room_type, room_price, room_status, room_area)
VALUES ('R001','Single','100.0','Available','25'),
       ('R002','Double','150.0','Booked','40'),
       ('R003','Suite','250.0','Available','60'),
       ('R004','Single','120.0','Booked','30'),
       ('R005','Double','160.0','Available','35');
INSERT INTO Booking(customer_id, room_id, check_in_date, check_out_date, total_amount)
VALUES ('C001','R001','2025-03-01','2025-03-05','400.0'),
       ('C002','R002','2025-03-02','2025-03-06','600.0'),
       ('C003','R003','2025-03-03','2025-03-07','1000.0'),
       ('C004','R004','2025-03-04','2025-03-08','480.0'),
       ('C005','R005','2025-03-05','2025-03-09','800.0');
INSERT INTO Payment(payment_id,booking_id, payment_method, payment_date, payment_amount)
VALUES ('1','1','Cash','2025-03-05','400.0'),
       ('2','2','Credit Card','2025-03-06','600.0'),
       ('3','3','Bank Transfer','2025-03-07','1000.0'),
       ('4','4','Cash','2025-03-08','480.0'),
       ('5','5','Credit Card','2025-03-09','800.0');
--3.Cập nhật dữ liệu
UPDATE Booking SET total_amount= total_amount*0.9 WHERE check_in_date < '2025-03-03';
--4.Xóa dữ liệu
DELETE FROM Payment WHERE payment_method='Cash' AND payment_amount <500;
-- 5. (3 điểm) Lấy thông tin khách hàng gồm: mã khách hàng, họ tên, email, số điện thoại được sắp xếp theo họ tên khách hàng giảm dần.
    SELECT customer_id as "Mã khách hàng",customer_full_name "Họ Tên",customer_email"Email",customer_phone"Số điện thoại" FROM Customer ORDER BY customer_full_name DESC ;
-- 6. (3 điểm) Lấy thông tin các phòng khách sạn gồm: mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo diện tích phòng tăng dần.
    SELECT room_id"Mã phòng", room_type"Loại phòng", room_price"Giá phòng", room_area"Diện tích phòng" FROM Room ORDER BY room_area ASC ;
-- 7. (3 điểm) Lấy thông tin khách hàng và phòng khách sạn đã đặt gồm: họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.
    SELECT c.customer_full_name"Họ tên khách hàng", b.room_id "Mã phòng",b.check_in_date"Ngày nhận phòng",b.check_out_date"Ngày trả phòng"  FROM Customer c join Booking b on c.customer_id = b.customer_id
                                                                                                                                            GROUP BY b.room_id, c.customer_full_name, b.check_in_date, b.check_out_date;
-- 8. (3 điểm) Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán tăng dần.
    SELECT c.customer_id"Mã khách hàng",c.customer_full_name"Họ tên khách hàng",p.payment_method"Phương thức thanh toàn",p.payment_amount"Số tiền thanh toán" FROM Customer c join Booking B on c.customer_id = B.customer_id
    join Payment P on B.booking_id = P.booking_id GROUP BY c.customer_id, c.customer_full_name, p.payment_method, p.payment_amount ORDER BY p.payment_amount ASC ;
-- 9. (3 điểm) Lấy tất cả thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng (Z-A).
    SELECT * FROM Customer ORDER BY customer_full_name DESC LIMIT 3 OFFSET 1;
-- 10. (5 điểm) Lấy danh sách khách hàng đã đặt ít nhất 2 phòng gồm : mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
    SELECT c.customer_id,c.customer_full_name,count(b.room_id)as "Số lượng phòng đã đặt" FROM Customer c join Booking B on c.customer_id = B.customer_id
    GROUP BY c.customer_id, c.customer_full_name HAVING count(b.room_id)>=2;
-- 11. (5 điểm) Lấy danh sách các phòng từng có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và số lần đã đặt.
    SELECT  B.room_id ,R.room_type,R.room_price, count(B.customer_id) as"số lần đặt phòng" FROM Customer c join Booking B on c.customer_id = B.customer_id
    join Room R on R.room_id = B.room_id GROUP BY B.room_id, R.room_type, R.room_price HAVING count(B.customer_id) >=3;
-- 12. (5 điểm) Lấy danh sách các khách hàng có tổng số tiền đã thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền đã thanh toán.
    SELECT C.customer_id,C.customer_full_name,B.room_id,sum(p.payment_amount) FROM Customer C JOIN Booking B on C.customer_id = B.customer_id
    JOIN Payment P on B.booking_id = P.booking_id GROUP BY C.customer_id, C.customer_full_name, B.room_id HAVING sum(p.payment_amount)>1000;
-- 13. (6 điểm) Lấy danh sách các khách hàng gồm : mã KH, Họ tên, email, sđt có họ tên chứa chữ "Minh" hoặc địa chỉ ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần.
    SELECT customer_id,customer_full_name,customer_phone FROM Customer
    WHERE customer_full_name LIKE '%Minh%' OR customer_address LIKE 'Hanoi%' ORDER BY customer_full_name;
-- 14. (4 điểm)  Lấy danh sách thông tin các phòng gồm : mã phòng, loại phòng, giá , sắp xếp theo giá phòng giảm dần.Chỉ lấy 5 phòng và bỏ qua 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng).
SELECT room_id,room_type,room_price FROM Room
ORDER BY room_price DESC LIMIT 5 OFFSET 5;
--15.
CREATE VIEW view_room_customer AS
    SELECT R.room_id,R.room_type,C.customer_id,C.customer_full_name From Customer C JOIN Booking B on C.customer_id = B.customer_id
    JOIN Room R on R.room_id = B.room_id GROUP BY R.room_id, R.room_type, C.customer_id, C.customer_full_name;
--16
CREATE VIEW view_booking AS
SELECT C.customer_id,C.customer_full_name,R.room_id,R.room_area,B.check_in_date From Customer C JOIN Booking B on C.customer_id = B.customer_id
JOIN Room R on R.room_id = B.room_id GROUP BY C.customer_id, C.customer_full_name, R.room_id, R.room_area, B.check_in_date HAVING R.room_area > 30;
--17
CREATE OR REPLACE FUNCTION check_insert_booking()
RETURNS TRIGGER AS $$
    BEGIN
        IF NEW.check_in_date > NEW.check_out_date THEN
            RAISE EXCEPTION 'Ngày đặt phòng không thể sau ngày trả phòng được !';
        end if;
        RETURN NEW;
    END;
    $$ LANGUAGE plpgsql;
CREATE TRIGGER trg_check_insert_booking
    BEFORE INSERT ON Booking
    FOR EACH ROW
    EXECUTE FUNCTION check_insert_booking();
--18
CREATE OR REPLACE FUNCTION update_room_status_on_booking()
RETURNS TRIGGER AS $$
    BEGIN
        UPDATE  Room SET room_status = 'Booked' WHERE room_id= NEW.room_id;
    end;
    $$ LANGUAGE plpgsql;
CREATE TRIGGER trg_update_room_status_on_booking
    AFTER  INSERT ON Booking
    FOR EACH ROW
    EXECUTE FUNCTION update_room_status_on_booking();
--19
CREATE OR REPLACE PROCEDURE add_customer (
    a_customer_id VARCHAR(5)  ,
    a_customer_full_name VARCHAR(100)  ,
    a_customer_email VARCHAR(100)  ,
    a_customer_phone VARCHAR(15)  ,
    a_customer_address VARCHAR(255)
)
LANGUAGE plpgsql AS $$
    BEGIN
        if exists(select 1 from Customer where customer_id=a_customer_id) then
            raise exception 'khach hang % da ton tai',a_customer_id;
        end if;
        insert into Customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
        VALUES (a_customer_id,a_customer_full_name,a_customer_email,a_customer_phone,a_customer_address);
        raise notice 'da them khach hang thanh cong';
    END ;
    $$;
call add_customer('C007','le xuan tung','tungle@gmail.com','0856344168','Hanoi,Vietnam');
--20
CREATE OR REPLACE PROCEDURE add_payment(
    p_booking_id INT,
    p_payment_method VARCHAR(50) ,
    p_payment_date DATE,
    p_payment_amount DECIMAL(10,2)

)
LANGUAGE plpgsql AS $$
    BEGIN
        INSERT INTO Payment(booking_id, payment_method, payment_date, payment_amount) VALUES (p_booking_id,p_payment_method,p_payment_date,p_payment_amount);
    end;
    $$;