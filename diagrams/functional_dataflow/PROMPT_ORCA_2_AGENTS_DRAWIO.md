# Prompt triển khai trong Orca — 2 agent, sửa trực tiếp draw.io hiện tại

Sao chép phần prompt dưới đây vào Orca. Đây là yêu cầu triển khai và kiểm tra kết quả, không chỉ đề xuất cách vẽ.

---

Bạn hãy dùng đúng **2 worker agent trong Orca** để hoàn thiện bộ sơ đồ APB–UART hiện tại. Dùng các skill `orca-cli`, `orchestration` và `diagram-design` đã cài; đọc hướng dẫn khớp phiên bản từ CLI thực tế trước khi dispatch. Không thay worker Orca bằng subagent của công cụ khác. Kiểm tra session đang chạy và tái sử dụng session phù hợp, không sinh thêm agent con hoặc coordinator thường trực.

## 1. File chính và nguồn đối chiếu

Chỉnh sửa **trực tiếp** file này:

`C:/Engineering/TKS_EDABK/SPI2APB_UART/diagrams/functional_dataflow/APB_UART_FUNCTIONAL_DATAFLOW.drawio`

Giữ nguyên tên/đường dẫn file chính và ID của các trang đang có. Không tạo một file draw.io phiên bản mới để thay cho việc sửa file trên. Các bản trong `architecture_viterbi` là tham khảo lịch sử, không phải nguồn sơ đồ chính của tác vụ này. Không chạy generator cũ theo cách ghi đè các chỉnh sửa thủ công.

Nguồn RTL duy nhất:

`C:/Engineering/TKS_EDABK/SPI2APB_UART/rtl`

Specs:

`C:/Engineering/TKS_EDABK/Bao_cao/Huong_dan/HD-APB-UART-tuong-tac.html`

Bản ghi đối chiếu đã có:

`C:/Engineering/TKS_EDABK/SPI2APB_UART/diagrams/architecture_viterbi/DOI_CHIEU_SPECS_VA_RTL.md`

Các nguồn hình thức:

- `C:/Engineering/VLSI/BTL Viterbi/02_So_do/path_storage_microarchitecture_rut_gon.drawio`
- `C:/Users/tuana/.codex/plugins/cache/diagram-design/diagram-design/2.6.232/skills/diagram-design/SKILL.md`
- `references/type-architecture.md`, `references/type-state.md`, quy tắc connector/geometry cùng skill đó.

Đọc AGENTS.md áp dụng và các nguồn cần thiết. Cây SPI2APB_UART trước đó chưa có Git; kiểm tra lại, nếu vẫn không có thì ghi SHA256 của RTL và file draw.io làm mốc. Kiểm tra source đã thay đổi từ lần rà soát trước chưa. Không dùng báo cáo PASS cũ làm bằng chứng mới.

## 2. Đầu ra theo từng trang

Giữ **11 trang module** hiện tại, mỗi module một trang. Mỗi trang chia thành ba vùng có tên rõ ràng và khoảng trống đủ rộng:

1. **KIẾN TRÚC TỔNG THỂ:** vị trí/giao tiếp của module, các khối con chính hoặc các phần chức năng lớn; thể hiện luồng dữ liệu chính vào → xử lý → ra. Tên và số instance bám RTL. Không vẽ lại cùng một hình I/O đơn lẻ để gọi là kiến trúc.
2. **KIẾN TRÚC CHỨC NĂNG:** các chức năng bên trong, dataflow và điều khiển giữa chúng. Dùng register bank, mux, decoder, counter, comparator, parity/XOR khi thực sự giúp giải thích RTL. Giữ mức kiến trúc, không cần triển khai từng cổng logic hay từng FF của một bus.
3. **FSMD — ĐIỀU KHIỂN VÀ DATAPATH:** sơ đồ trạng thái gắn với thao tác dữ liệu, điều kiện chuyển và các enable/feedback cần thiết. Với module không có FSM, ghi ngắn **“Không có FSM riêng”**, kèm đường cập nhật thanh ghi/quan hệ tổ hợp tương ứng; không bịa FSM để đủ hình.

Danh sách trang:

`tt_um_hust_apb_uart`, `apb_uart`, `apb_uart_core`, `spi2apb`, `apb_regs`, `baud_timing`, `uart_tx`, `uart_rx`, `irq_ctrl`, `rts_ctrl`, `sync_2ff`.

Không tạo 33 trang mới; ba vùng trên nằm trong trang của module tương ứng. Có thể tăng kích thước trang và bố trí ba vùng theo hàng hoặc cột để giữ chữ đọc được. Không ép vừa A4 hoặc thu chữ quá nhỏ để nhét hình.

## 3. Chuẩn trình bày bắt buộc

- Khối nền trắng, đường viền/chữ/dây đen. Có thể dùng khung **nét đứt có màu** để phân vùng chức năng; màu không mang ý nghĩa logic 0/1.
- **Tên khối nằm giữa khối**, căn giữa ngang/dọc. **Tên tín hiệu ở bên ngoài khối**, sát đúng chân I/O, không đè đường dây hoặc trộn vào tên khối. Nhãn đi theo khối khi kéo sửa.
- Luồng data chính ưu tiên trái → phải. Dây tín hiệu nét liền, thẳng hoặc vuông góc, có hướng rõ ràng và bám thật vào terminal của khối. Không dùng dây xiên; vạch chéo đánh dấu bus không tính là dây xiên.
- Mỗi tín hiệu/bus có độ rộng rõ ràng, kèm vạch chéo và số bit. Không suy diễn bus có cùng độ rộng chỉ vì có tên gần giống nhau. Nếu gộp bus theo chức năng, phải ghi chính xác các trường và độ rộng, đồng thời phân biệt bus trình bày với net thực trong RTL.
- Tín hiệu nhiều khối dùng chung đi trên **đường phân phối riêng phía dưới vùng kiến trúc**, mỗi net một đường, rẽ nhánh có chấm nối. Clock/reset/enable chung phải nhìn rõ nguồn và từng đích. Có thể nối bằng nhãn để tránh các nhánh dài cắt ngang vùng dataflow.
- Chỉ dùng label cho các đường dài/hồi tiếp/gây nhiều giao nhau. Giữ các đường data chính nối trực tiếp nếu bố cục cho phép. **Không biến toàn bộ hình thành các hộp I/O rời chỉ có nhãn.**
- Hai connector cùng nhãn trong **cùng một vùng hình** biểu diễn cùng net. Kiểm tra một nguồn, mọi đích đúng và độ rộng thống nhất; không nối nhầm hai net giữa vùng tổng thể và vùng chức năng vì trùng tên. Gắn metadata phạm vi/figure cho label nếu cần.
- Giao dây không có chấm là không nối; ưu tiên rút bằng label để hạn chế giao dây. Không có đoạn dây khác net đè trùng, dây chạy xuyên khối, nhánh lơ lửng chưa gán net hoặc mũi tên mất đầu nối.
- Vòng tròn/oval cho state, mũi tên cho transition, nhãn điều kiện trên transition. Chỉ dùng hình thoi cho phép quyết định trong biểu diễn thuật toán/ASM thích hợp, không trộn lẫn với state mà không có quy ước.
- Hình chữ nhật/register bank dùng cho datapath; mux/decoder và ký hiệu clock/reset phải có ý nghĩa đúng. Chấm nối và điểm không nối phải phân biệt được ở ảnh xuất.
- Tên technical dùng đúng RTL; mô tả chức năng ngắn bằng tiếng Việt. Không thêm giải thích dài, log kỹ thuật, thang điểm hay ghi chú quá trình thực hiện vào trong hình.

## 4. Yêu cầu chính xác chức năng và FSMD

Đọc toàn bộ 11 file RTL thực tế. Kiểm tra tên/hướng/rộng I/O; register map; instance; clock/reset; strobe; điều kiện giữ/cập nhật; độ trễ; ưu tiên đồng thời. Phân biệt yêu cầu specs với lựa chọn triển khai.

- `uart_tx`: các state hiện tại `IDLE=0`, `WAIT_CTS=1`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5`. Kiểm tra điều kiện tick, phase==15, CTS active low, cfg[5], cfg[3], cfg[2], last_bit, bit index, cập nhật parity và stop thứ hai. Không ghi “mỗi tick đổi state” vì một bit có 16 tick. `tx_done=(tx_state==IDLE)`.
- `uart_rx`: các state `IDLE=0`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5`. Kiểm tra start bằng rx_prev/rx_sync, `rx_sample=tick && rx_phase==7`, false start, data/parity, từng stop bit, hoàn tất ở mẫu stop cuối. Vẽ đúng nhánh hủy START khi write_cfg/write_baud, soft_reset và default. Không tự thêm majority vote vì RTL hiện tại dùng mẫu đơn.
- `spi2apb`: state bus `APB_IDLE`, `APB_SETUP`, `APB_ACCESS`. SPI SCLK chỉ là đầu vào được đồng bộ, **không phải clock của FF**. Ngoài FSM APB còn có bit_count/command/data/response/error: thể hiện các mốc 7/47/54/55, giới hạn 56 bit và độ rộng response_index. Không bịa FSM SPI không có trong RTL hoặc quên ưu tiên các nhánh sau case bus_state.
- `apb_regs`: không có state FSM mã hóa riêng. Trình bày logic cập nhật thanh ghi và ưu tiên reset > cập nhật bình thường; read-clear và rx_complete cùng cạnh; overrun giữ byte cũ; write CFG/BAUD; reset_hold; pready=1; E1–E5.
- `baud_timing`: bộ đếm 12 bit, acc 4 bit, sum 5 bit, ngưỡng 12 bit, tick enable. Reset/soft_reset/write_baud và trường hợp tick phải khớp thứ tự code. Không biến tick thành clock hay biến ngưỡng chia thành state FSM.
- `irq_ctrl`: IRQ đăng ký; điều kiện mặt nạ IER và xóa mềm/cứng. `rts_ctrl`: quan hệ tổ hợp và FF reset_pending. `sync_2ff`: đúng chuỗi 2 FF, cùng pclk/presetn, reset=1.
- Các wrapper/core thuần cấu trúc không có FSM riêng: thể hiện kết nối hierarchy; nếu tham chiếu FSMD con thì ghi rõ module, không gọi đó là state của wrapper.
- Phân biệt ký hiệu thao tác tuần tự (cập nhật tại cạnh clock, dùng giá trị cũ khi xét điều kiện) với biểu thức tổ hợp. Không thêm register/chu kỳ pipeline do cách tách khối trên hình.
- FSMD phải có reset/điểm khởi đầu, self-loop chờ/giữ khi cần, điều kiện chuyển, thao tác datapath, xử lý default và thứ tự ưu tiên. Không dùng chữ “else” mơ hồ khi có nhiều điều kiện ưu tiên; đưa định nghĩa điều kiện rút gọn ngắn trong vùng FSMD khi cần.

Các điểm phiên bản đã biết, cần kiểm tra lại từ nguồn chứ không tự sửa RTL: E3 TXDATA hiện xét pstrb[0]; RTS có reset_pending theo TB thầy; MISO chặn theo cs_sync thay vì CS thô. Chưa có toàn văn specs 1.2 để kết luận mọi điểm đều đạt. Nếu gặp khác biệt mới, ghi bằng chứng và giữ sơ đồ bám RTL đang dùng; không sửa giao diện hoặc mã nguồn để làm hình trông khớp.

## 5. Phân công đúng 2 agent và quyền ghi file

Ưu tiên hai worker Antigravity theo chính sách hiện có. Xác minh model/account thực sự truy cập được trước khi launch: P02 `gemini-4-hydrogen-medium`, P03 `gemini-4-neon-high` nếu nhiệm vụ khó cần P03. Không tự đổi sang model khác khi model không khả dụng; ghi rõ mismatch và xin lựa chọn cần thiết. Catalog hay tên profile không tự chứng minh inference thành công.

### Agent A — Architecture / Dataflow

Nhiệm vụ: đọc RTL/specs, kiểm kê 11 trang, vẽ/căn lại hai vùng **kiến trúc tổng thể** và **kiến trúc chức năng** trên mỗi trang. Sửa trực tiếp file draw.io chính; giữ nội dung đang có nếu chưa thay thế xong. Kiểm tra net/label/bus/clock/reset và bố cục theo mục 3. Chuẩn bị vùng FSMD trống đủ diện tích, giao vị trí/ID các vùng cho Agent B. Không tự vẽ FSMD thay Agent B.

### Agent B — FSMD / Independent Review

Nhiệm vụ ban đầu: chỉ đọc nguồn và file draw.io; chuẩn bị bảng state/transition/guard/action, chỉ ra khác biệt specs/RTL và góp ý kiến trúc cho Agent A. Sau khi A bàn giao quyền ghi, mở lại **phiên bản mới nhất từ đĩa**, điền vùng FSMD của 11 trang và kiểm tra độc lập kiến trúc/dataflow A đã vẽ. Sửa lỗi tìm được trong phạm vi tác vụ và ghi căn cứ; phối hợp với A nếu thay đổi kiến trúc lớn.

### Quy tắc đồng bộ bắt buộc

Hai agent được đọc/phân tích song song, nhưng **chỉ một agent được ghi file draw.io tại một thời điểm**, kể cả khi làm hai trang khác nhau: mxfile là một file dùng chung.

1. A giữ quyền ghi đầu tiên. B chỉ đọc/phản hồi trong giai đoạn này.
2. A lưu, kiểm tra XML, ghi hash phiên bản vừa lưu, gửi receipt bàn giao qua cơ chế Orca thực sự hỗ trợ và ngừng ghi.
3. B xác nhận đúng hash và reload từ đĩa, rồi mới nhận quyền ghi.
4. B lưu FSMD và review, ghi hash, bàn giao trạng thái READY_FOR_REVIEW.
5. A đọc để review FSMD/kết quả tổng thể. Nếu cần sửa tiếp, bàn giao lại quyền ghi rõ ràng; không sửa đồng thời.
6. Không bấm Save ở một tab draw.io cũ có bộ đệm lỗi thời. Bảo toàn nội dung chưa lưu của người dùng trước khi thay bằng nội dung từ đĩa; nếu có xung đột thật thì ghi rõ, không tự bỏ thay đổi của người dùng.

Không tạo worktree chỉ để chia một file draw.io không có Git. Không commit/push/publish. Không sửa RTL, specs hoặc các dự án TKS/Viterbi tham khảo. Giữ số worker đúng 2; không claim dispatch/receipt/review nếu chưa có bằng chứng từ Orca.

## 6. Kiểm tra trước khi hoàn tất

- File chính mở/chỉnh sửa được trong Draw.io Integration của VS Code hoặc diagrams.net; vẫn đủ 11 trang đúng module, đúng page ID ban đầu.
- Mỗi trang có đủ ba vùng theo mục 2; vùng FSMD không có FSM phải nói đúng bản chất, không có state giả.
- Đối chiếu từng cổng và độ rộng với RTL; từng net/label có một nguồn và đủ các đích; alias có cùng tên/rộng/phạm vi.
- FSMD TX/RX/SPI đủ state thật, transition có điều kiện đúng, action đúng cạnh clock/phase và reset/default/priority. Review chéo A↔B có bằng chứng.
- Tên khối ở giữa; tên tín hiệu bên ngoài, không chồng chữ/dây; mũi tên không xuyên hộp; đường chung ở dưới; các dataflow quan trọng nối trực tiếp khi có thể; mọi hình giữ chuẩn đen trắng/khung nét đứt đã chọn.
- Kiểm tra cả XML/geometry và **ảnh hiển thị thực tế của từng vùng trên từng trang**, gồm nhãn bus và vòng phản hồi. Một XML hợp lệ hoặc một ảnh montage thu nhỏ chưa đủ để kết luận bố cục sạch.
- Xuất lại PNG/SVG trong thư mục previews đang có và cập nhật README/VERIFICATION hiện có nếu cần. Các file draw.io từng trang trong modules nếu còn dùng phải đồng bộ với file chính, không để hai nội dung mâu thuẫn.
- Ghi đúng lệnh/tool/version/exit status đã chạy, hash đầu vào/cuối, trang đã kiểm tra, lỗi còn lại. Không chạy generator cũ làm mất sửa tay. Không gọi kiểm tra hình là mô phỏng, formal, synthesis hay STA.
- Đối chiếu lại SHA256 RTL: 11 file không thay đổi.

Chỉ báo DONE khi hoàn tất sửa trực tiếp file chính, kiểm tra đạt và không còn lỗi bố cục/kết nối/FSMD đã phát hiện trong phạm vi này. Nếu bị chặn do công cụ, model hay thiếu nội dung chưa lưu, ghi BLOCKED với bằng chứng và bước tiếp theo cụ thể, không nhận hoàn thành thay cho một lần dispatch.

## 7. Trả kết quả

Trả lời ngắn bằng tiếng Việt: link file draw.io chính, link ảnh xem trước đã cập nhật, số trang/vùng đã hoàn thiện, hai agent thực tế đã dùng (tool/model/effort), kết quả kiểm tra và những điểm specs chưa chốt. Không thay file chính bằng một đường dẫn bản nháp khác. Không tuyên bố “đạt mọi specs” nếu vẫn có các điểm phiên bản chưa được thầy xác nhận.

---

## Trạng thái chuẩn bị tại phiên Codex

- Prompt: READY.
- Thực thi Orca: BLOCKED tại bước khởi chạy; chưa tạo/dispatch worker nào.
- CLI đã thử: `orca skills get orchestration`.
- Lỗi quan sát: `The term 'orca' is not recognized as a name of a cmdlet, function, script file, or executable program.`
- ORCA_CLI_COMMAND / ORCA_DEV_REPO_ROOT / ORCA_TERMINAL_HANDLE không có giá trị trong phiên kiểm tra.
- Không thay worker Orca bằng worker khác, không sửa file draw.io trong bước chuẩn bị prompt.
- Manifest kèm theo ghi đường dẫn, hash file hiện tại, 11 page ID và hash RTL; đây là điểm bàn giao, không phải bằng chứng đã chạy hai agent.
