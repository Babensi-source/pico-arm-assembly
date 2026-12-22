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

// Wrapper to write to an output pin (0 = low/off, 1 = high/on)
void my_gpio_put(uint pin, bool value) {
    gpio_put(pin, value);
}

// Wrapper to read an input pin (returns 0 or 1)
bool my_gpio_get(uint pin) {
    return gpio_get(pin);
}
