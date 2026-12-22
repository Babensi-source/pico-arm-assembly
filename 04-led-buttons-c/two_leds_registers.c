#include "pico/stdlib.h" // Pico functions

#define LED_PIN 0 // LED 1 on GP0
#define LED2_PIN 6 // LED 2 on GP6
#define ON_BTN 1 // ON button on GP1
#define OFF_BTN 2 // OFF button on GP2

#define SIO_GPIO_IN (*(volatile uint32_t *)(SIO_BASE + 0x04)) // read the pins
#define GPIO_OUT_SET (*(volatile uint32_t *)(SIO_BASE + 0x14)) // turn pins on
#define GPIO_OUT_CLR (*(volatile uint32_t *)(SIO_BASE + 0x18)) // turn pins off

int main() {
    gpio_init(LED_PIN); // Set up LED 1
    gpio_set_dir(LED_PIN, GPIO_OUT); // LED 1 is an output

    gpio_init(LED2_PIN); // Set up LED 2
    gpio_set_dir(LED2_PIN, GPIO_OUT); // LED 2 is an output

    gpio_init(ON_BTN); // Set up the ON button
    gpio_set_dir(ON_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(ON_BTN); // High when not pressed

    gpio_init(OFF_BTN); // Set up the OFF button
    gpio_set_dir(OFF_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(OFF_BTN); // High when not pressed

    while (true) {
        if (!(SIO_GPIO_IN & (1u << ON_BTN))) { // If ON is pressed
            GPIO_OUT_SET = (1u << LED_PIN) | (1u << LED2_PIN); // Turn both LEDs on
        }

        if (!(SIO_GPIO_IN & (1u << OFF_BTN))) { // If OFF is pressed
            GPIO_OUT_CLR = (1u << LED_PIN) | (1u << LED2_PIN); // Turn both LEDs off
        }
    }
}
