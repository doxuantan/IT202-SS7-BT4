/* 
Đây là một tình huống cực kỳ kinh điển trong SQL liên quan đến cách xử lý giá trị NULL. Nó đã khiến không ít "Data Analyst" phải đau đầu vì logic trông có vẻ đúng nhưng kết quả lại rỗng.

Dưới đây là lời giải chi tiết cho bài nộp của Tân:

1. Khám nghiệm tử thi: Logic toán học (Boolean Logic)
Trong MySQL (và chuẩn SQL nói chung), giá trị NULL không phải là "không có gì", mà là "chưa xác định" (Unknown).

Khi bạn viết id NOT IN (1, 2, NULL), về mặt logic toán học, nó sẽ được phân rã thành:
id <> 1 AND id <> 2 AND id <> NULL

Theo quy tắc của Boolean Logic trong SQL:

Bất kỳ phép so sánh nào với NULL (như <>, =, >) đều trả về kết quả là UNKNOWN.

Phép toán AND chỉ trả về TRUE nếu tất cả các vế đều là TRUE.

Chỉ cần một vế là UNKNOWN, kết quả cuối cùng của cả chuỗi AND sẽ là FALSE hoặc UNKNOWN.

Vì điều kiện WHERE chỉ cho phép những dòng có giá trị TRUE đi qua, nên khi kết quả là UNKNOWN, SQL sẽ loại bỏ toàn bộ các dòng đó. Đó là lý do tại sao tập hợp trả về bị rỗng (0 dòng), dù thực tế có những khóa học chưa có người đăng ký.

2. Giải pháp kiến trúc: Vá mệnh đề bên trong Subquery
Để "sống sót" qua các đợt rác dữ liệu có chứa NULL, bạn cần đảm bảo Subquery của mình không bao giờ trả về giá trị NULL. Bạn phải vá thêm một mệnh đề lọc vào ngay bên trong Subquery.

Mệnh đề cần vá: WHERE course_id IS NOT NUL */

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Loại bỏ rác NULL
);
 