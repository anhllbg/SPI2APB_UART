# SPI2APB_UART

RTL Verilog của cầu SPI → APB và UART, cùng bộ sơ đồ kiến trúc, dataflow và ảnh xem trước.

- [rtl/](rtl/): nguồn triển khai chính, gồm 11 module.
- [Sơ đồ draw.io chính](diagrams/functional_dataflow/APB_UART_FUNCTIONAL_DATAFLOW.drawio): 11 trang module, chỉnh sửa bằng Draw.io Integration trong VS Code hoặc diagrams.net.
- [Ảnh xem trước](diagrams/functional_dataflow/previews/) và [hướng dẫn sơ đồ](diagrams/functional_dataflow/README.md).
- [Đối chiếu specs và RTL](diagrams/architecture_viterbi/DOI_CHIEU_SPECS_VA_RTL.md).

`tt_um_hust_apb_uart` tích hợp `spi2apb` và `apb_uart_core`. Các bản trong `diagrams/architecture_viterbi/` và `diagrams/RTL_FUNCTIONAL_ARCHITECTURE.drawio` là tài liệu tham khảo lịch sử; file trong `functional_dataflow/` ở trên là sơ đồ chính của tác vụ hiện tại.

Repository hiện chứa RTL và tài liệu sơ đồ; chưa kèm testbench, build script hay toàn văn specs. Các báo cáo `VERIFICATION.json` ghi kết quả của từng lần rà soát trước, không phải kết quả kiểm chứng mới khi đưa dự án lên Git. Đợt hoàn thiện ba vùng kiến trúc tổng thể, kiến trúc chức năng và FSMD trên mỗi trang vẫn đang chờ triển khai.
