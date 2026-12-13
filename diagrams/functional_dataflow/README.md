# Sơ đồ kiến trúc, chức năng và FSMD — APB–UART

Mở [APB_UART_FUNCTIONAL_DATAFLOW.drawio](APB_UART_FUNCTIONAL_DATAFLOW.drawio), gồm **11 trang module** giữ nguyên toàn bộ ID gốc (`functional_tt_um_hust_apb_uart` … `functional_sync_2ff`), đã xác nhận mở và chỉnh sửa được trực tiếp trong Draw.io (diagrams.net / VS Code Draw.io Integration). Thư mục `modules/` chứa 11 file đồng bộ theo từng trang; `previews/` chứa ảnh xuất SVG/PNG từ engine Draw.io thực tế; `PREVIEW_ALL.png` là ảnh tổng hợp.

## Cấu trúc 3 vùng hoàn chỉnh trên cả 11 trang (33 vùng)

1. **KIẾN TRÚC TỔNG THỂ** (khung nét đứt xanh dương `#2563EB`): vị trí/giao tiếp của module, các instance con hoặc khối chức năng chính và luồng dữ liệu thuận trái → phải.
2. **KIẾN TRÚC CHỨC NĂNG** (khung nét đứt xanh ngọc `#0D9488`): phân rã mức kiến trúc bám sát `rtl/*.v` (ngân hàng FF đúng số bit thực, bộ giải mã, mux, bộ cộng/đếm, so sánh, XOR parity, đồng bộ 2-FF), không thêm chu kỳ pipeline hay instance giả.
3. **FSMD — ĐIỀU KHIỂN VÀ DATAPATH** (khung nét đứt hổ phách `#D97706`):
   - Dùng hình oval trạng thái **chỉ cho 3 khối có FSM mã hóa thực**: `spi2apb` (chỉ 3 state bus APB `APB_IDLE/SETUP/ACCESS`, kèm luồng datapath SPI 56 bit sau `case`), `uart_tx` (6 state `IDLE/WAIT_CTS/START/DATA/PARITY/STOP`, 16 tick/bit), `uart_rx` (5 state `IDLE/START/DATA/PARITY/STOP`, mẫu đơn `rx_phase==7`).
   - 8 module còn lại (`tt_um_hust_apb_uart`, `apb_uart`, `apb_uart_core`, `apb_regs`, `baud_timing`, `irq_ctrl`, `rts_ctrl`, `sync_2ff`) ghi rõ **“Không có FSM riêng”** kèm đường cập nhật thanh ghi, thứ tự ưu tiên, ma trận đồng cạnh hoặc sơ đồ ủy quyền phân cấp thực từ RTL (không bịa trạng thái giả).

## Quy ước trình bày & phạm vi nhãn

- Nền khối/oval trắng, viền/chữ/dây đen; chỉ khung phân vùng nét đứt có màu (màu không mang ý nghĩa logic 0/1).
- Tên khối căn giữa khối; tên tín hiệu nằm ngoài khối và gắn con theo khối để đi theo khi kéo sửa trong draw.io.
- Dây tín hiệu vuông góc có mũi tên, gắn vào terminal thật của khối, có vạch chéo kèm số bit; luồng data chính nối trực tiếp trái → phải; tín hiệu dùng chung đi trên đường phân phối phía dưới có chấm nối, ghi rõ nguồn và từng đích.
- Phạm vi alias giới hạn chặt theo `(pageScope, regionScope)` trên cả ba vùng `overview`, `functional`, `fsmd`.

## Ghi chú đối chiếu & trạng thái rà soát

- Nguồn RTL duy nhất: `rtl/*.v` (11/11 file giữ nguyên SHA256, đối chiếu trong `VERIFICATION.json`).
- Các khác biệt phiên bản Specs 1.1 so với RTL hiện hành (E3 `TXDATA` xét `pstrb[0]` theo SI-04; `rts_ctrl` có FF `reset_pending` theo SI-09; `spi2apb` chặn `spi_miso` theo `cs_sync` thay vì `spi_cs_n` thô; `uart_rx` lấy mẫu đơn tại `rx_phase==7`; chưa có toàn văn Specs 1.2) được giữ bám sát RTL và ghi rõ trong `VERIFICATION.json` cùng `diagrams/architecture_viterbi/DOI_CHIEU_SPECS_VA_RTL.md`.
- Trạng thái: **`DONE — REVIEW_PASS`**, ngày 13/12/2026. Hai worker Orca Antigravity **Gemini 4 Neon (High), effort High** đã hoàn tất sửa trực tiếp, đồng bộ 11 file module và PNG/SVG, kiểm tra XML/net/alias/hình học, mở/chỉnh sửa trên Draw.io thực tế và rà soát thị giác 33/33 vùng. Review chéo của A xác nhận ba lỗi alias/đường phân phối được sửa, 11 vùng FSMD không đổi và 11 hash RTL giữ nguyên.
- SHA256 sơ đồ cuối: `731a9bbda2b9b1a194893600f2e2ba1b3f53c0e230e86a08b097944df944ef8b`. Bộ kiểm tra bổ sung tái hiện 28 lỗi trước sửa và 0 lỗi sau sửa; bằng chứng và giới hạn nằm trong `VERIFICATION.json`. Kiểm tra sơ đồ không thay thế mô phỏng chức năng, formal, synthesis hay STA.
- `.gitattributes` giữ nguyên byte các file draw.io trong bộ này khi lưu/lấy từ Git để hash của file chính khớp bản đã review.
