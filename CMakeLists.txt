# Raspberry Pi Pico VS Code extension support
if(WIN32)
    set(USERHOME $ENV{USERPROFILE})
else()
    set(USERHOME $ENV{HOME})
endif()
set(sdkVersion 2.3.1)
set(toolchainVersion 15_2_Rel1)
set(picotoolVersion 2.3.1)
set(picoVscode ${USERHOME}/.pico-sdk/cmake/pico-vscode.cmake)
if (EXISTS ${picoVscode})
    include(${picoVscode})
endif()

set(PICO_BOARD pico CACHE STRING "Board type")

cmake_minimum_required(VERSION 3.13)
include(pico_sdk_import.cmake)
project(pico_arm_assembly C CXX ASM)

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 17)

pico_sdk_init()

# Adds one program that prints over USB and is built as a .uf2 file
function(add_pico_program name)
    add_executable(${name} ${ARGN})
    pico_enable_stdio_uart(${name} 0)
    pico_enable_stdio_usb(${name} 1)
    pico_add_extra_outputs(${name})
    target_link_libraries(${name} pico_stdlib)
endfunction()

add_pico_program(array_average 01-array-average/average.S)
add_pico_program(led_buttons_sdk 02-led-buttons-sdk/led_switch.S 02-led-buttons-sdk/gpio_wrappers.c)
add_pico_program(led_buttons_registers 03-led-buttons-registers/led_switch.S 03-led-buttons-registers/gpio_wrappers.c)
add_pico_program(led_c_sdk 04-led-buttons-c/led_sdk.c)
add_pico_program(led_c_registers 04-led-buttons-c/led_registers.c)
add_pico_program(two_leds_c_registers 04-led-buttons-c/two_leds_registers.c)
