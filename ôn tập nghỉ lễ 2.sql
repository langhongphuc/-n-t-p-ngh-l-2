CREATE DATABASE on_tap_nghi_le_2;

USE on_tap_nghi_le_2;

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' 
-- có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
-- Vì em không có danh mục 'Nước giải khát' ở BTTH 1 nên em sẽ thay thành 'Đồ ăn' ạ
SELECT *
FROM products
WHERE category = 'Đồ ăn'
	  AND (price between 10000 AND 50000)
      AND stock > 0;
      
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội"
SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%'
	  OR address = 'Hà Nội';
      
-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. 
-- Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT order_id, order_date, status, full_name
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
order by order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. 
-- Hãy in ra biên lai gồm: Tên khách hàng , Ngày mua , Tên sản phẩm , Số lượng mua , Đơn giá
SELECT c.full_name, o.order_date, p.product_name, od.quantity, p.price
FROM order_details od
INNER JOIN orders o
ON od.order_id = o.id
INNER JOIN customers c
ON o.customer_id = c.id
JOIN products p
ON c.product_id = p.id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng 
-- nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ.
SELECT *
FROM customers c
WHERE NOT exists (
	  SELECT 1
      FROM orders
      WHERE o.customer_id = c.id);