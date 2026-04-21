/*
Tổng số đơn: Dùng COUNT(*) đơn giản để đếm tất cả các bản ghi của từng user_id.
Đếm số đơn hủy: Mình dùng SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END).
Logic: Với mỗi dòng, nếu trạng thái là 'CANCELLED', nó sẽ trả về 1, ngược lại trả về 0. Hàm SUM cộng tất cả các số 1 này lại, kết quả chính là tổng số đơn bị hủy.
Lọc kết quả: Vì yêu cầu lọc dựa trên kết quả của hàm tổng hợp (tổng đơn >= 10 và đơn hủy > 5), mình bắt buộc phải dùng mệnh đề HAVING sau khi đã GROUP BY.
*/
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    total_bookings >= 10 
    AND total_cancelled > 5;