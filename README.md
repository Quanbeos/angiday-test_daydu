# ANGIDAY 0.2.0

Chơi để chọn bữa ăn cùng bạn bè, lưu món muốn thử và xem lại món đã ăn. Phiên bản này dành cho một máy hoặc nhóm nhỏ trong mạng riêng. Chưa triển khai Internet.

## Chạy trong vài bước

1. Dùng Node.js 22.14 trở lên kèm npm. Phiên bản đã kiểm thử là 24.24.0.
2. Giải nén gói, mở thư mục angiday chứa package.json. Tài nguyên đồ họa, phông chữ, âm thanh và thư viện QR đã có sẵn. Không cần cài thêm gói npm.
3. Trên Windows nhấp đúp start.cmd. Hoặc mở Terminal trong thư mục angiday và chạy lệnh bên dưới.
4. Giữ cửa sổ lệnh mở, vào [trang người chơi](http://127.0.0.1:4380/). Nhấn Ctrl+C trong Terminal để dừng.

~~~sh
npm start
~~~

Chọn biểu tượng loa để bật âm thanh, thay âm lượng hoặc giảm chuyển động. Nút dấu hỏi giải thích luật chơi. Dùng Bộ lọc để chọn loại món, mức chi tối đa cho mỗi người và bật gợi ý. Gợi ý dùng quy tắc giờ, khu vực, thời tiết tự chọn, món đã thích và lịch sử trên thiết bị. Khu vực thay đổi thứ tự ưu tiên và truy vấn bản đồ. Danh mục mặc định có 30 món mẫu, giá và hình ảnh mang tính minh họa.

## Thử ngay

- Đại chiến cả hội. Chọn Tạo phòng, nhập tên, chọn một chiến binh. Nếu chỉ có một mình, giữ ít nhất hai món hợp lệ rồi chọn Đấu tập với Cáo. Trận tập không cộng XP hay xu.
- Chơi hai người trên một máy. Mở một cửa sổ thường và một cửa sổ ẩn danh hoặc hai hồ sơ riêng. Vào phòng bằng liên kết hoặc mã 12 ký tự. Hai tab cùng hồ sơ thường dùng chung cookie. Mỗi khách cần xác nhận sẵn sàng sau khi xem danh sách món. Chủ phòng bấm Bắt đầu.
- Chơi trên nhiều thiết bị cần cấu hình HTTPS mạng riêng như hướng dẫn trong docs/security.md. Quét QR của địa chỉ 127.0.0.1 trên điện thoại sẽ trỏ đến chính điện thoại đó.
- Hộp bí mật tránh lặp món vừa ra nếu có lựa chọn khác. Gắp món dùng ảnh, các nút mũi tên hoặc phím mũi tên khi một ô có tiêu điểm.
- Cặp đôi ăn ý cho phép vuốt hoặc dùng nút chọn. Có thể gửi ngay danh sách đã thích, các món chưa xem sẽ bị bỏ qua. Cả hội chọn món chờ đủ phiếu kín và cho bỏ phiếu lại khi hòa. Nếu còn nhiều món, mỗi người tự chốt trong danh sách đồng hạng.
- Sau khi chọn món, thử chốt, đánh dấu đã ăn, lưu yêu thích, xem cách làm, tải ảnh, tìm quán hoặc mở liên kết đặt món do Admin nhập. Các món loại trừ được bỏ khỏi trò chơi mới. Hãy kiểm tra lại nguyên liệu với quán khi có dị ứng.
- Khách lưu lịch sử trên trình duyệt. Tài khoản có lịch sử riêng trên máy chủ. Tạo tài khoản bằng tên và mật khẩu riêng từ 12 ký tự. Hiện chưa có khôi phục mật khẩu qua email. Thử mục Ăn cùng hội để lập hội, mời bằng mã riêng 16 ký tự, hẹn giờ và xem bảng xếp hạng. Bấm Làm mới khi tới giờ hẹn.

## Quản trị

Dừng bản đang chạy rồi khởi động lại từ Terminal tương tác bằng lệnh sau. Lệnh này mở đồng thời trang người chơi và cổng quản trị. Mọi phòng đang chơi kết thúc khi dừng máy chủ.

~~~sh
npm run admin
~~~

Mở [trang quản trị](http://127.0.0.1:4381/) trên máy chủ. Nhập mã riêng in trong Terminal trong vòng 5 phút. Mã dùng một lần, phiên kéo dài 15 phút. Tránh gửi ảnh chụp Terminal cho người khác. Cần khởi động lại để nhận mã mới.

- Luật chơi áp dụng cho phòng mới. Có thể hoàn tác một lần. Các mục quản lý hiển thị số liệu và trạng thái thực của máy chủ.
- Thêm quán, ưu đãi, liên kết đặt món, thông báo hoặc nội dung cần hiển thị. Kiểm tra địa chỉ, hạn dùng và tên miền đích trước khi đăng. Người chơi tải lại trang để lấy dữ liệu mới.
- Để thử duyệt món, dùng tài khoản người chơi gửi đề xuất trong Của tôi. Vào Góp món, nhập vũ khí rồi duyệt. Món đã duyệt có biểu tượng thay thế và tên riêng. Muốn có ảnh vẽ cùng công thức như kho gốc cần bổ sung các tài nguyên tương ứng.
- Admin có thể khóa tài khoản, cấp hoặc thu hồi VIP thủ công, xem lịch sử đổi xu và trả lời hỗ trợ. VIP có viền hồ sơ, ẩn quảng cáo và tài trợ, không ảnh hưởng sức mạnh. Chưa có quy trình thanh toán, đối soát hay chia doanh thu.

## Kiểm tra lại

~~~sh
npm run check
npm test
~~~

Đọc docs/architecture.md về luồng dữ liệu, docs/security.md về giới hạn vận hành, docs/verification.md về kết quả và những trường hợp chưa kiểm chứng. Dữ liệu phát sinh ở .local/ không được đóng gói. Giữ bản sao an toàn trước khi đổi phiên bản.
