// Arduino IDE chỉ quản lý cổng USB. Giao tiếp SPI, UART2 và kiểm tra nằm trong demo.c.
#include "demo.h"

static bool ready = false;
static uint32_t lastCheck;

void setup() {
    Serial.begin(115200);
    delay(500);
    Serial.println("\r\nDE2-115 | ESP32 SPI master 2 MHz | UART2 115200 8N1");
    if (!demo_init()) {
        Serial.println("FAIL ESP32: khong khoi tao duoc SPI/UART2. Kiem tra board va nhan EN.");
        while (true) delay(1000);
    }
}

void loop() {
    // Cấu hình lại sau khi FPGA vừa được nạp hoặc người dùng nhấn KEY0.
    if (!ready) {
        if (!demo_start()) {
            Serial.printf("FAIL %s. Thu lai sau 1 s.\r\n", demo_error());
            delay(1000);
            return;
        }
        Serial.println("PASS SPI + UART2: 55 A5 00 FF. Nhap chuoi ngan, chon No line ending.");
        ready = true;
        lastCheck = millis();
    }

    // Đọc từng byte từ USB và chỉ hiển thị dữ liệu thực nhận trên RX2.
    if (Serial.available() > 0) {
        uint8_t data = (uint8_t)Serial.read();
        uint8_t echo;
        if (demo_exchange(data, &echo)) {
            Serial.write(echo);
        } else {
            Serial.printf("\r\nFAIL 0x%02X: %s\r\n", (unsigned)data, demo_error());
            ready = false;
        }
    } else if (millis() - lastCheck >= 250) {
        lastCheck = millis();
        ready = demo_check();
        if (!ready) Serial.printf("\r\nMAT KET NOI: %s\r\n", demo_error());
    } else {
        delay(1);
    }
}
