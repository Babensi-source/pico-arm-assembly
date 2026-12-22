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
button_loop:
    MOVS R0, #2
    BL my_gpio_get
    MOV R4, R0 @ R4 = GP2: 0 pressed, 1 released

    MOVS R0, #3
    BL my_gpio_get
    MOV R5, R0 @ R5 = GP3: 0 pressed, 1 released

    CMP R4, #0
    BNE check_gp3 @ If GP2 is released, check GP3

    CMP R5, #0
    BEQ button_loop @ Both pressed: ignore them

    @ GP2 pressed by itself: turn both LEDs on
    MOVS R0, #0
    MOVS R1, #1
    BL my_gpio_put
    MOVS R0, #1
    MOVS R1, #1
    BL my_gpio_put
    B button_loop

check_gp3:
    CMP R5, #0
    BNE button_loop @ Neither is pressed: check again

    @ GP3 pressed by itself: turn both LEDs off
    MOVS R0, #0
    MOVS R1, #0
    BL my_gpio_put
    MOVS R0, #1
    MOVS R1, #0
    BL my_gpio_put
    B button_loop
