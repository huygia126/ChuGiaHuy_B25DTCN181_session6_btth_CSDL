/*
Users 
   JOIN
Bookings (lọc status = COMPLETED)
   JOIN
Hotels (lấy star_rating)
   ↓
GROUP BY (user + star_rating)
   ↓
SUM(total_price)
   ↓
HAVING (> 50 triệu)
   ↓
ORDER BY (5 sao trước, rồi tiền giảm dần)

*/

/*
quy trình chống bẫy : Loại rác từ đầu → SUM chuẩn hơn + nhanh hơn

*/


SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b 
    ON u.user_id = b.user_id
JOIN Hotels h 
    ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'
    AND b.total_price > 0
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,     -- 5 sao lên trước
    total_spent DESC;       -- chi nhiều đứng trên


