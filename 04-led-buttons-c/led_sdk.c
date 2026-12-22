#include "pico/stdlib.h" // Pico functions

#define LED_PIN 0 // LED on GP0
#define ON_BTN 1 // ON button on GP1
#define OFF_BTN 2 // OFF button on GP2

int main() {
    gpio_init(LED_PIN); // Set up the LED
    gpio_set_dir(LED_PIN, GPIO_OUT); // LED is an output

    gpio_init(ON_BTN); // Set up the ON button
    gpio_set_dir(ON_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(ON_BTN); // Keep the input high when not pressed

    gpio_init(OFF_BTN); // Set up the OFF button
    gpio_set_dir(OFF_BTN, GPIO_IN); // Button is an input
    gpio_pull_up(OFF_BTN); // Keep the input high when not pressed

    while (true) {
        if (!gpio_get(ON_BTN)) { // If ON is pressed
            gpio_put(LED_PIN, 1); // Turn the LED on
        }

        if (!gpio_get(OFF_BTN)) { // If OFF is pressed
            gpio_put(LED_PIN, 0); // Turn the LED off
        }
    }
}
