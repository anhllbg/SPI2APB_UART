// ESP32 cổ điển, Arduino-ESP32 3.3.7. Dùng trình điều khiển C của ESP-IDF.
#include "demo.h"
#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "driver/gpio.h"
#include "driver/spi_master.h"
#include "driver/uart.h"
#include "esp_rom_sys.h"
#include "esp_timer.h"

#define PIN_SCLK GPIO_NUM_18
#define PIN_MISO GPIO_NUM_19
#define PIN_MOSI GPIO_NUM_23
#define PIN_CS   GPIO_NUM_27
#define PIN_TX2  GPIO_NUM_17
#define PIN_RX2  GPIO_NUM_16
#define LINK     UART_NUM_2

// Chỉ số SPI bằng địa chỉ byte APB chia cho 4.
enum { REG_TXDATA = 0, REG_RXDATA, REG_CFG, REG_CTRL, REG_STAT, REG_BAUD, REG_IER };
enum { TX_DONE = 0x01, RX_DONE = 0x02, PARITY_ERR = 0x04,
       FRAME_ERR = 0x40, OVERRUN = 0x80 };
enum { START_TX = 1, SOFT_RST = 0x100, CFG_8N1 = 3, BAUD_115200 = 0x900D, IRQ_RX_ERR = 6 };

static spi_device_handle_t fpga;
static char message[128];

const char *demo_error(void) {
    return message;
}

static bool fail(const char *reason) {
    snprintf(message, sizeof message, "%s", reason);
    return false;
}

bool demo_init(void) {
    // Giữ CS_N ở 1 trước khi bật SPI để tránh tạo khung giả lúc khởi động.
    if (gpio_set_level(PIN_CS, 1) != ESP_OK ||
        gpio_set_direction(PIN_CS, GPIO_MODE_OUTPUT) != ESP_OK) return false;

    spi_bus_config_t bus = {
        .mosi_io_num = PIN_MOSI, .miso_io_num = PIN_MISO, .sclk_io_num = PIN_SCLK,
        .quadwp_io_num = -1, .quadhd_io_num = -1, .max_transfer_sz = 8
    };
    spi_device_interface_config_t device = {
        .mode = 0, .clock_speed_hz = 2000000, .spics_io_num = -1, .queue_size = 1
    };
    if (spi_bus_initialize(SPI3_HOST, &bus, SPI_DMA_DISABLED) != ESP_OK ||
        spi_bus_add_device(SPI3_HOST, &device, &fpga) != ESP_OK) return false;

    // Dùng UART2 cho đường nối FPGA, để UART0 riêng cho Serial Monitor.
    uart_config_t uart = {
        .baud_rate = 115200, .data_bits = UART_DATA_8_BITS,
        .parity = UART_PARITY_DISABLE, .stop_bits = UART_STOP_BITS_1,
        .flow_ctrl = UART_HW_FLOWCTRL_DISABLE, .source_clk = UART_SCLK_DEFAULT
    };
    return uart_param_config(LINK, &uart) == ESP_OK &&
           uart_set_pin(LINK, PIN_TX2, PIN_RX2, UART_PIN_NO_CHANGE, UART_PIN_NO_CHANGE) == ESP_OK &&
           uart_driver_install(LINK, 256, 0, 0, NULL, 0) == ESP_OK &&
           uart_set_rx_full_threshold(LINK, 1) == ESP_OK &&
           uart_set_rx_timeout(LINK, 2) == ESP_OK;
}

// Giữ CS_N thấp trọn 56 bit. Gửi MSB trước, byte thứ hai để trống cho cầu SPI-APB.
static bool transfer(uint8_t cmd, uint32_t data, uint32_t *result) {
    uint8_t tx[8] = {cmd, 0, data >> 24, data >> 16, data >> 8, data, 0, 0};
    uint8_t rx[8] = {0};
    spi_transaction_t frame = {
        .length = 56, .rxlength = 56, .tx_buffer = tx, .rx_buffer = rx
    };
    gpio_set_level(PIN_CS, 0);
    esp_rom_delay_us(1);
    esp_err_t status = spi_device_polling_transmit(fpga, &frame);
    esp_rom_delay_us(1);
    gpio_set_level(PIN_CS, 1);
    esp_rom_delay_us(1);
    if (status != ESP_OK) return fail("SPI: loi truyen khung");

    // Kiểm tra phần đệm và hai bit lỗi cuối trước khi sử dụng dữ liệu đọc về.
    if (rx[0] || rx[1] || (rx[6] & 0xFC))
        return fail("SPI: sai dinh dang MISO, kiem tra JP5 va GND");
    if (rx[6] & 2) return fail("SPI: cmd_error");
    if (rx[6] & 1) return fail("APB: PSLVERR");
    if (result) {
        *result = ((uint32_t)rx[2] << 24) | ((uint32_t)rx[3] << 16) |
                  ((uint32_t)rx[4] << 8) | rx[5];
    }
    return true;
}

static bool write_reg(uint8_t reg, uint32_t value) {
    return transfer(0x80 | reg, value, NULL);
}

static bool expect_reg(uint8_t reg, uint32_t expected) {
    uint32_t actual;
    if (!transfer(reg, 0, &actual)) return false;
    if (actual == expected) return true;
    snprintf(message, sizeof message, "SPI: APB[0x%02X] = 0x%08lX, can 0x%08lX",
             (unsigned)(reg * 4), (unsigned long)actual, (unsigned long)expected);
    return false;
}

bool demo_check(void) {
    // CFG trở về 0 khi nhấn KEY0. Đọc lại để phát hiện FPGA vừa reset.
    return expect_reg(REG_CFG, CFG_8N1);
}

static bool wait_stat(uint32_t mask) {
    // Đọc STAT trước RXDATA vì đọc RXDATA sẽ xóa cờ nhận và các cờ lỗi.
    int64_t deadline = esp_timer_get_time() + 20000;
    do {
        uint32_t stat;
        if (!transfer(REG_STAT, 0, &stat)) return false;
        if (stat & OVERRUN) return fail("UART: overrun");
        if (stat & FRAME_ERR) return fail("UART: frame error");
        if (stat & PARITY_ERR) return fail("UART: parity error");
        if ((stat & mask) == mask) return true;
    } while (esp_timer_get_time() < deadline);
    if (mask == RX_DONE) return fail("UART: FPGA chua nhan, kiem tra TX2 -> JP5.2");
    return fail("UART: TX_DONE van bang 0");
}

bool demo_exchange(uint8_t data, uint8_t *echo) {
    // Gửi một byte sang RX của FPGA, rồi lấy byte đã nhận qua thanh ghi RXDATA.
    uint32_t received;
    if (uart_write_bytes(LINK, &data, 1) != 1) return fail("UART2: loi ghi TX2");
    if (!wait_stat(RX_DONE) || !transfer(REG_RXDATA, 0, &received)) return false;
    if (received != data) return fail("UART: RXDATA khac byte gui tu TX2");

    // Phát lại đúng byte đọc từ RXDATA. Chờ FPGA phát xong trước khi gửi byte mới.
    if (!wait_stat(TX_DONE) || !write_reg(REG_TXDATA, received) ||
        !write_reg(REG_CTRL, START_TX)) return false;
    if (uart_read_bytes(LINK, echo, 1, pdMS_TO_TICKS(50) + 1) != 1)
        return fail("UART: ESP32 chua nhan, kiem tra JP5.1 -> RX2");
    if (*echo != data) return fail("UART: RX2 khac du lieu ban dau");
    return wait_stat(TX_DONE);
}

bool demo_start(void) {
    // Khôi phục mặc định và đối chiếu BAUD để phát hiện MISO bị giữ ở mức 0.
    if (!write_reg(REG_CTRL, SOFT_RST) || !expect_reg(REG_BAUD, BAUD_115200) ||
        !expect_reg(REG_CFG, 0) || !expect_reg(REG_IER, 0) ||
        !expect_reg(REG_STAT, TX_DONE)) return false;

    // Cấu hình 115200, 8N1 và ngắt nhận/lỗi, rồi đọc lại cả ba thanh ghi.
    if (!write_reg(REG_BAUD, BAUD_115200) || !write_reg(REG_CFG, CFG_8N1) ||
        !write_reg(REG_IER, IRQ_RX_ERR) || !expect_reg(REG_BAUD, BAUD_115200) ||
        !demo_check() || !expect_reg(REG_IER, IRQ_RX_ERR)) return false;

    // Loại bỏ byte cũ khi nạp FPGA và kiểm tra các mẫu xen kẽ, toàn 0, toàn 1.
    if (uart_flush_input(LINK) != ESP_OK) return fail("UART2: khong xoa duoc bo dem");
    const uint8_t patterns[] = {0x55, 0xA5, 0x00, 0xFF};
    for (unsigned i = 0; i < sizeof patterns; ++i) {
        uint8_t echo;
        if (!demo_exchange(patterns[i], &echo)) return false;
    }
    return true;
}
