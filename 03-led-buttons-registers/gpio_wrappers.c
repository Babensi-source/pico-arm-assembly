#include "pico/stdlib.h"
#include "hardware/gpio.h"

// Wrapper to initialize a pin
void my_gpio_init(uint pin) {
    gpio_init(pin);
}

// Wrapper to set pin direction (0 = input, 1 = output)
void my_gpio_set_dir(uint pin, bool out) {
    gpio_set_dir(pin, out);
}

// Wrapper to turn on pull-up resistor
void my_gpio_pull_up(uint pin) {
    gpio_pull_up(pin);
}
