# V4 Simple — phạm vi chức năng
Ngày 30/12/2026. Trạng thái: ĐÃ DUYỆT 4 mục chính và 4 tab Menu & Kho. Chỉ làm bản mẫu dữ liệu giả; chưa viết code app thật.
Chỉ làm trên v4-simple. Giữ main (V2/V3), v4-development và mọi lịch sử; không xóa, merge, deploy, ghi database thật hoặc phát sinh chi phí. Nhánh mới khởi tạo từ fb48caf nhưng không bắt buộc kế thừa kiến trúc V3. Chỉ dùng dữ liệu giả trong demo/test; không đưa thông tin khách lên GitHub.

## 1. POS
- Tìm/chọn món theo danh mục, sửa số lượng trực tiếp, options/add-on, món tự nhập với tên, số lượng, giá bán và giá vốn; thiếu vốn phải cảnh báo.
- Giảm giá $ hoặc %, tips, phí ship, thanh toán Cash/PayID/Bank Transfer. Ô số tự chọn giá trị cũ để nhập đè, không có 05.
- Tên khách, ngày nhận một ô DD/MM/YYYY đủ năm, đặt trước.
- Pick up: ẩn tên người nhận, địa chỉ, phí ship; SĐT tùy chọn.
- Delivery/AusPost: tên người nhận, SĐT, địa chỉ nhiều dòng, phí ship; bắt buộc đủ thông tin giao nhận khi lưu. Địa chỉ dán nguyên văn, không tách suburb/state/postcode, không kiểm tra định dạng.
- Lưu đơn giữ hàng; Hoàn thành trừ kho; đặt trước được lưu khi thiếu hàng nhưng phải đủ hàng trước hoàn thành.
- Bill nhiệt 58mm phong cách V3, logo gốc khi triển khai, tên món đậm, options/add-on dưới tên, SL x đơn giá và thành tiền, thông tin giao nhận, giảm giá/tips/ship khi phát sinh, tổng thanh toán AUD, không in giá vốn, trắng đen, khoảng trắng đầu/cuối. Pick up không in địa chỉ/ship.

## 2. Đơn hàng
- Giữ toàn bộ lịch sử, tìm mã đơn/tên khách/SĐT, lọc ngày/trạng thái/giao nhận.
- Xem, sửa món/số lượng/options/giảm giá/thông tin khách/ngày nhận, sửa giá vốn món ngoài menu trực tiếp, hoàn thành, hủy, in lại bill.
- Hủy không xóa lịch sử; giải phóng giữ hàng hoặc xử lý hoàn kho phù hợp. Sửa đơn đồng bộ tiền, tồn, vốn; không trừ hai lần.

## 3. Menu & Kho (4 tab: Menu, Kho, Giá vốn FIFO, Công thức chuẩn)
### Menu
- Thêm/sửa món, tên/mô tả VI/EN, ảnh, giá, danh mục chính/phụ, thứ tự, ẩn/hiện, options/add-on, liên kết nguyên liệu/công thức/tồn, đồng bộ POS và website. Món ngừng bán chỉ ẩn, không xóa lịch sử.
- Giá mới chỉ áp dụng đơn mới, không đổi đơn giá/options/add-on/giảm giá đã lưu trong đơn cũ.
### Kho
- Nhập hàng trực tiếp không chuyển V2; ngày nhập, số lượng, giá vốn lô; tồn thực tế, giữ hàng, khả dụng; kiểm kê; hao hụt/hư hỏng.
- Trạng thái có sẵn/đặt trước/ẩn; tồn 0 đặt trước, tồn dương có sẵn nếu được hiển thị; cảnh báo còn dưới 3 đơn vị bán.
### FIFO
- Lô nhập trước còn tồn dùng trước; xem nhập/đã dùng/còn lại; sửa giá vốn lô cập nhật mọi phân bổ liên quan.
- Giá vốn hàng bán/công thức, bán theo gram/ml/đơn vị; thiếu vốn cảnh báo không mặc định 0; không bỏ qua lô thiếu vốn; hao hụt theo vốn thực tế; giữ mốc kiểm kê thực tế khi tính lịch sử.
### Công thức chuẩn
- Giữ công thức hiện tại, tạo/sửa theo món; chọn nguyên liệu từ kho bằng ID, định lượng gram/ml/phần/gói; thành phần cố định, options theo lựa chọn thực tế, add-on; thêm/sửa/bỏ lựa chọn khỏi danh sách; đồng bộ POS; xem vốn dự kiến. Không yêu cầu nhập lại công thức.

## 4. Báo cáo
- Tuần/tháng/năm, chọn kỳ trước. Chỉ 7 chỉ số: doanh thu sau giảm giá, giá vốn FIFO, hao hụt, tips, lợi nhuận, số đơn, món bán chạy.
- Lợi nhuận = doanh thu sau giảm giá - giá vốn FIFO - hao hụt + tips.
- Ship thu hộ/chi hộ, cộng tổng khách trả nhưng loại khỏi báo cáo và lợi nhuận.
- Không dòng tiền, kế toán, công nợ, nguồn vốn, quản lý tài chính, chi phí vận hành hay dashboard dư thừa.

## Quy tắc triển khai
- Giao diện gọn, ít thao tác, bỏ chú thích dài. Giữ database và lịch sử đơn hiện tại; không tự mở rộng phạm vi.
- Các chi tiết chưa được duyệt riêng (thời điểm ghi nhận báo cáo, xử lý hoàn kho đơn hoàn thành, cách giữ hàng đặt trước thiếu tồn, quyền sửa đơn) cần xác nhận nếu ảnh hưởng nghiệp vụ; không tự suy diễn hoặc ghi dữ liệu thật.
- Danh sách trên tổng hợp yêu cầu đã duyệt trước đây và chi tiết đề xuất trong phiên này; cấu trúc 4 mục và 4 tab đã duyệt; chi tiết nghiệp vụ chưa chốt vẫn cần xác nhận. Phiên sau đọc file này trước, không tiếp tục V4 cũ. Chưa viết code, chưa triển khai.

## Website khách hàng
- Mã nguồn main: index.html đọc current-version.json (version 33, checkout-v33.html). Checkout đọc Supabase REST products và product_categories; gọi RPC save_order_details, send_order_email_choice, commit_order_stock. V3 manager-spa.js gọi get_print_orders_v3. Đã kiểm tra mã nguồn, chưa kiểm chứng giao dịch trực tiếp hoặc nội dung RPC server.
- V4 nội bộ không sửa website khách, manifest, checkout, RPC/API hoặc database thật khi chị chưa duyệt. Giữ luồng gửi đơn; thay đổi menu sau triển khai được duyệt phải tương thích dữ liệu website đang đọc.
- Đơn website phải hiện trong Đơn hàng V4, dùng chung lịch sử, không tạo trùng; kiểm thử trước triển khai.
- Giá mới không đổi giá đã lưu trong đơn cũ, kể cả đơn website.
