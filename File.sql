--tạo bảng orderinfo
CREATE TABLE orderinfo (
    order_id serial PRIMARY KEY ,
    customer_id int NOT NULL,
    order_date date NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    status varchar(20)
);
--Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
INSERT INTO orderinfo (customer_id, order_date, total_amount, status) VALUES
                                                                          (1, '2024-09-15', 350000.00, 'Completed'),
                                                                          (2, '2024-10-05', 750000.00, 'Pending'),
                                                                          (3, '2024-10-18', 1200000.00, 'Completed'),
                                                                          (4, '2024-11-02', 480000.00, 'Cancelled'),
                                                                          (5, '2024-11-20', 950000.00, 'Processing');

--1. Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
select order_id,customer_id,order_date,total_amount,status
from orderinfo
where total_amount > 500000;

--2. Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
select order_id,customer_id,order_date,total_amount,status
from orderinfo
where order_date between '2024-10-01' and '2024-10-31';

--3. Liệt kê các đơn hàng có trạng thái khác "Completed"
select order_id,customer_id,order_date,total_amount,status
from orderinfo
where status <> 'Completed';

--4. Lấy 2 đơn hàng mới nhất
select order_id,customer_id,order_date,total_amount,status
from orderinfo
order by order_date desc
    limit 2;