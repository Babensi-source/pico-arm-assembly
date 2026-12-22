.syntax unified
.cpu cortex-m0plus
.thumb

.thumb_func @ Necessary because SDK uses BLX
.global main @ Provide program starting address to linker

main:
    MOVS R0, #0 @ GP0
    BL my_gpio_init @ Prepare GP0

    MOVS R0, #0 @ GP0
    MOVS R1, #1 @ 1 means output
    BL my_gpio_set_dir @ Set GP0 as an output
@--------------------------------------------------------------------
    MOVS R0, #1 @ GP1
    BL my_gpio_init @ Prepare GP1

    MOVS R0, #1 @ GP1
    MOVS R1, #1 @ 1 means output
    BL my_gpio_set_dir @ Set GP1 as an output
@--------------------------------------------------------------------
    MOVS R0, #2 @ GP2
    BL my_gpio_init @ Prepare GP2

    MOVS R0, #2 @ GP2
    MOVS R1, #0 @ 0 means input
    BL my_gpio_set_dir @ Set GP2 as an input

    MOVS R0, #2 @ GP2
    BL my_gpio_pull_up @ Button reads 1 when not pressed
@---------------------------------------------------------------------
    MOVS R0, #3 @ GP3
    BL my_gpio_init @ Prepare GP3

    MOVS R0, #3 @ GP3
    MOVS R1, #0 @ 0 means input
    BL my_gpio_set_dir @ Set GP3 as an input

    MOVS R0, #3 @ GP3
    BL my_gpio_pull_up @ Button reads 1 when not pressed
@--------------------------------------------------------------------
    LDR R6, =0xD0000000 @ SIO base address: direct GPIO access

button_loop:
    LDR R4, [R6, #4] @ Read the Pico's GPIO input register

    @ Check GP2 (bit 2)
    MOVS R0, #4 @ 4 in binary is 0b0100 (bit 2 is 1)
    ANDS R0, R4 @ R0 will be 0 if GP2 is pressed, 4 if released

    @ Check GP3 (bit 3)
    MOVS R1, #8 @ 8 in binary is 0b1000 (bit 3 is 1)
    ANDS R1, R4 @ R1 will be 0 if GP3 is pressed, 8 if released

    CMP R0, #0 @ Is GP2 pressed? (0 = pressed)
    BNE check_gp3 @ No, so look at GP3 instead

    CMP R1, #0 @ GP2 is pressed. Is GP3 pressed too?
    BEQ button_loop @ Both pressed: ignore, start over

    MOVS R2, #3 @ 0b0011 = bits for GP0 and GP1
    STR R2, [R6, #0x14] @ Write to GPIO_OUT_SET: both LEDs turn on
    B button_loop @ Go back and read the buttons again

check_gp3:
    CMP R1, #0 @ Is GP3 pressed?
    BNE button_loop @ No: neither button is pressed; check again

    MOVS R2, #3 @ Select GP0 and GP1
    STR R2, [R6, #0x18] @ GPIO_OUT_CLR: turn both LEDs off
    B button_loop @ Check the buttons again
