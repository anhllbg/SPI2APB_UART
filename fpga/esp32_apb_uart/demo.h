#ifndef DE2_ESP32_DEMO_H
#define DE2_ESP32_DEMO_H

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

bool demo_init(void);
bool demo_start(void);
bool demo_exchange(uint8_t data, uint8_t *echo);
bool demo_check(void);
const char *demo_error(void);

#ifdef __cplusplus
}
#endif
#endif
