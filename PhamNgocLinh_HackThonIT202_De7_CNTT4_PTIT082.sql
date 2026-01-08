DROP DATABASE IF EXISTS phamngoclinh_hackathons;
CREATE DATABASE phamngoclinh_hackathons;
USE phamngoclinh_hackathons;


CREATE TABLE Customer (
         customer_id	VARCHAR(5) PRIMARY KEY ,
         customer_name VARCHAR(100),
         customer_email	VARCHAR(100) UNIQUE,
		 customer_phone	VARCHAR(15) UNIQUE,
         customer_address	VARCHAR(255)
);

CREATE TABLE Product (
	     product_id	VARCHAR(5)  PRIMARY KEY ,
         product_name	VARCHAR(50) NOT NULL,
		 category	VARCHAR(20) NOT NULL,
         product_price	DECIMAL(10, 2) NOT NULL,
         stock_quantity	INT NOT NULL
);

CREATE TABLE Orders (
	     order_id	INT Auto_Increment PRIMARY KEY ,
         customer_id	VARCHAR(5) ,
         -- khoa ngoai 
          FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
         product_id	VARCHAR(5),
         -- khoa ngoai 
           FOREIGN KEY (product_id) REFERENCES Product(product_id),
         order_date	DATE NOT NULL,
         order_quantity	INT NOT NULL,
         total_amount	DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Payment (
	     payment_id	INT Auto_Increment PRIMARY KEY ,
         order_id INT NOT NULL,
         -- khoa ngoai 
          FOREIGN KEY (order_id) REFERENCES Orders(order_id),
		payment_date	DATE NOT NULL,
		payment_method	VARCHAR(50) NOT NULL, 
        payment_status	VARCHAR(50) NOT NULL
);

INSERT INTO Customer VALUES
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Hanoi'),
('C002','Tran Thi Mai','mai.tran@example.com','0987654322','Ho Chi Minh'),
('C003','Le Minh Hoang','hoang.le@example.com','0987654323','Danang'),
('C004','Pham Hoang Nam','nam.pham@example.com','0987654324','Hue'),
('C005','Vu Minh Thu','thu.vu@example.com','0987654325','Hai Phong')
;

INSERT INTO Product VALUES
('P001','Laptop Dell','Electronics',15000.00,10),
('P002','iPhone 15','Electronics',20000.00,5),
('P003','T-Shirt','Clothing',200.00,50),
('P004','Running Shoes','Footwear',1500.00,20),
('P005','Table Lamp','Furniture',500.00,15)
;

INSERT INTO Orders VALUES
(1,'C001','P001','2025-06-01',1,15000.00),
(2,'C002','P003','2025-06-02',2,400.00),
(3,'C003','P002','2025-06-03',1,20000.00),
(4,'C001','P004','2025-06-03',1,1500.00),
(5,'C005','P001','2025-06-04',2,30000.00)
;

INSERT INTO Payment VALUES
(1,1,'2025-06-01','Banking','Paid'),
(2,2,'2025-06-02','Cash','Paid'),
(3,3,'2025-06-03','Credit Card','Paid'),
(4,4,'2025-06-04','Banking','Pending'),
(5,5,'2025-06-05','Credit Card','Paid')
;

-- PHẦN 2: Truy vấn dữ liệu cơ bản
-- Cập nhật thông tin khách hàng. Hãy viết câu lệnh thay đổi số điện thoại của khách hàng có customer_id = 'C001' thành "0999888777".(
UPDATE Customer SET customer_phone	='0999888777' WHERE customer_id = 'C001' ;

-- Thay đổi kho hàng. Do sản phẩm có mã P003 đang bán chạy, hãy cập nhật stock_quantity tăng thêm 50 đơn vị và tăng product_price lên 10%.
UPDATE Product SET stock_quantity = stock_quantity +50 ,
                    product_price = product_price * 0.1
WHERE product_id= 'P003';

-- Viết câu lệnh xóa tất cả các bản ghi trong bảng Payment có payment_status là "Pending" và phương thức thanh toán là "Banking".
SELECT *
FROM Payment
WHERE payment_status = 'Pending'
  AND payment_method='Banking';

-- Liệt kê danh sách sản phẩm gồm các cột: product_id, product_name, product_price thuộc danh mục 'Electronics' và có giá lớn hơn 10000. 
SELECT product_id, product_name, product_price FROM Product
WHERE category > 10000;

-- 7. Lấy thông tin customer_name, customer_email, customer_address của những khách hàng có họ là 'Nguyen'. (5 điểm)
SELECT  customer_name, customer_email, customer_address From Customer
WHERE customer_name LIKE '%Nguyen';

-- Hiển thị danh sách tất cả các đơn hàng gồm: order_id, order_date, total_amount. Kết quả sắp xếp theo total_amount giảm dần
SELECT order_id, order_date, total_amount FROM Orders ORDER BY total_amount DESC;

-- Lấy thông tin 3 bản ghi thanh toán mới nhất theo payment_date trong bảng Payment.
SELECT * FROM Payment WHERE payment_date  LIMIT 3;

--  Hiển thị thông tin các sản phẩm (product_id, product_name) từ bảng Product, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo 
SELECT product_id, product_name FROM Product LIMIT 3 OFFSET 2;


-- PHẦN 3: Truy vấn dữ liệu nâng cao
-- Hiển thị danh sách đơn hàng gồm: order_id, customer_name , product_name và total_amount. Chỉ lấy những đơn hàng có total_amount lớn hơn 1000.
-- SELECT order_id , customer_name ,product_name ,total_amount
-- FROM Orders 
-- JOIN total_amount ON customer_name = total_amount
-- JOIN Orders o ON  o.customer_name =c.customer_name 
-- GROUP BY order_id, customer_name, product_name 
-- HAVING total_amount >= 1000;

-- Tính tổng danh thu cho từng loại sản phẩm. Kết quả hiển thị 2 cột: category và Total_Revenue.
SELECT   order_id	,
       SUM(total_amount) AS total_revenue
FROM Orders
GROUP BY  order_id	;



-- Thống kê số lượng đơn hàng của mỗi khách hàng. Hiển thị customer_name và Order_Count. Chỉ hiện những khách hàng đã đặt từ 2 đơn trở lên.(
SELECT d.customer_id, d.customer_name, COUNT(a.order_quantity) AS Order_Count
FROM Customer d
JOIN Orders a ON d.customer_id = a.customer_id
GROUP BY d.customer_id, d.customer_name
HAVING COUNT(a.order_quantity) >= 2;

-- Lấy thông tin chi tiết các đơn hàng (order_id, customer_name, rototal_amount) có giá trị đơn hàng cao hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.
SELECT order_id,  total_amount AS rototal_amount
FROM Orders
WHERE  total_amount  > (SELECT AVG( total_amount ) FROM Orders);

-- Hiển thị customer_name và customer_phone của những khách hàng đã từng mua sản phẩm có danh mục là 'Electronics'.
-- SELECT DISTINCT c.customer_phone
-- FROM  Customer c
-- JOIN Orders a
-- ON 
-- a.customer_name =c.customer_name
-- JOIN Product d ON a.  product_id	= d.  product_id	
-- WHERE d. category = 'Electronics';
