# Sơ đồ chức năng và dataflow

Mở APB_UART_FUNCTIONAL_DATAFLOW.drawio, gồm 11 trang. modules/ có từng trang riêng; previews/ có SVG/PNG.

Tên khối nằm giữa khối; tên tín hiệu ở bên ngoài. Logic D/Q và trạng thái được gom bên trong chức năng tương ứng, không thêm chu kỳ hay thay đổi RTL. Đường data thuận đơn giản nối trực tiếp. Các đường hồi tiếp hoặc gây nhiều giao nhau được thay bằng đoạn dây ngắn có nhãn net; cùng tên net trong cùng một trang là cùng tín hiệu, cùng độ rộng. Nhãn tại cổng có thể có hai dòng: tên chân của khối và tên net kết nối.

Tín hiệu dùng chung có đường phân phối riêng phía dưới: net, nguồn và từng đích đều ghi rõ. Các nhánh ngắn trên rail liên kết bằng nhãn với chân cùng net trên khối, không phải dây chưa nối. Clock/reset cũng dùng cách này. Vạch chéo và số trên dây là số bit. IN/OUT dưới cùng liệt kê đầy đủ cổng module.

VERIFICATION.json giữ graph source→sink trước/sau gom chức năng và các điểm nhãn. Đã đối chiếu hash 11 RTL với bản được rà soát trước đó. Đây là sửa cách trình bày sơ đồ; không phải lần mô phỏng chức năng mới. Các điểm specs 1.1 cần phân biệt (E3, RTS và CS/MISO) giữ nguyên như DOI_CHIEU_SPECS_VA_RTL.md ở thư mục architecture_viterbi.
