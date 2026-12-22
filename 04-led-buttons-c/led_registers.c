#include "pico/stdlib.h"

#define LED_PIN 0
#define ON_BTN 1
#define OFF_BTN 2

#define SIO_GPIO_IN (*(volatile uint32_t *)(SIO_BASE + 0x04))
#define GPIO_OUT_SET (*(volatile uint32_t *)(SIO_BASE + 0x14))
#define GPIO_OUT_CLR (*(volatile uint32_t *)(SIO_BASE + 0x18))

int main() {
    gpio_init(LED_PIN); // Set up the LED
    gpio_set_dir(LED_PIN, GPIO_OUT); // LED is an output

    gpio_init(ON_BTN); // Set up the ON button
    gpio_set_dir(ON_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(ON_BTN); // Button reads high when idle

    gpio_init(OFF_BTN); // Set up the OFF button
    gpio_set_dir(OFF_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(OFF_BTN); // Button reads high when idle

    while (true) {
        if (!(SIO_GPIO_IN & (1u << ON_BTN))) {
            GPIO_OUT_SET = (1u << LED_PIN); // Turn the LED on
        }

        if (!(SIO_GPIO_IN & (1u << OFF_BTN))) {
            GPIO_OUT_CLR = (1u << LED_PIN); // Turn the LED off
        }
    }
}
