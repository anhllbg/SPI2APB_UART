# Sơ đồ kiến trúc đã rà soát

Mở RTL_FUNCTIONAL_ARCHITECTURE.drawio: 11 trang tương ứng 11 module. Bản chỉnh bố cục mới nằm trong architecture_viterbi; mỗi trang có PNG/SVG tương ứng trong previews.

Kiểu trình bày tham khảo Viterbi và quy tắc bố cục của diagram-design. Khối trắng, nét/chữ đen; màu chỉ dùng ở khung phân vùng nét đứt. Dây liền vuông góc; chấm là nhánh cùng net; cầu vượt là hai net khác nhau. Mỗi dây có vạch và nhãn số bit.

Các trang leaf tách logic tổ hợp và thanh ghi D/Q. D:n là biểu thức giá trị kế tiếp của thanh ghi n trong hình, không thêm register hay chu kỳ. Số DFF là bit khai báo RTL, không phải số cell sau tổng hợp. Đường hồi tiếp thể hiện cả trường hợp giữ giá trị. Các biểu thức cùng khối được gom để tránh vẽ từng cổng logic. Reset presetn bất đồng bộ tích cực thấp đi thẳng vào FF; soft_reset là điều kiện trong logic kế tiếp.

Specs nguồn: HD-APB-UART-tuong-tac.html, 1.1 (01/11/2026). Sơ đồ bám mã RTL hiện tại, có hai thay đổi theo testbench thầy tháng 12: E3 TXDATA xét pstrb[0] và RTS dùng reset_pending. Xem DOI_CHIEU_SPECS_VA_RTL.md để biết giới hạn đối chiếu.

VERIFICATION.json chứa hash nguồn và bằng chứng câu lệnh/phụ thuộc cho từng khối; kiểm tra cổng, bit, đường source→sink, giao dây, dây xuyên khối. Không có Git tại thư mục RTL này, dùng SHA256 để định danh. Việc rà soát hình không thay thế mô phỏng chức năng hay chứng minh tương đương.

`modules/` ch?a 11 file draw.io ri?ng t?ng trang. B?n REVIEWED c? t?n ri?ng v? VS Code ?ang gi? c?c tab b?n c? ch?a l?u; d?ng file REVIEWED ?? m? ??ng k?t qu? cu?i.
