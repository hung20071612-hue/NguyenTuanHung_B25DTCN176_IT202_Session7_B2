SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payment
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS temp

-- lỗi của bài là bảng dẫn xuất không có alias lí do là cứ là bảng Trong FROM là phải có tên 