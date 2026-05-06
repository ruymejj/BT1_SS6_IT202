-- Lỗi chính trong đoạn code của bạn là việc sử dụng hàm gộp SUM(total_price) ngay trong mệnh đề WHERE.

-- Thứ tự thực thi (Execution Order) của SQL:
-- FROM & JOIN: Xác định nguồn dữ liệu.
-- WHERE: Lọc các bản ghi cá nhân (từng dòng) dựa trên điều kiện.
-- GROUP BY: Nhóm các dòng lại với nhau.
-- HAVING: Lọc các nhóm sau khi đã gộp dữ liệu.
-- SELECT: Chọn các cột để hiển thị.
-- ORDER BY: Sắp xếp kết quả cuối cùng.

-- Sửa lỗi
SELECT city, SUM(total_price) AS revenue FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city
HAVING SUM(total_price) > 0;