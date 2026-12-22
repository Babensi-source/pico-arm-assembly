.syntax unified
.cpu cortex-m0plus
.thumb

.thumb_func @ Necessary because SDK uses BLX
.global main @ Provide program starting address to linker

main:
    BL stdio_init_all @ Initialize UART or USB

loop:
    LDR R0, =my_array
    MOVS R1, #8 @ 8 elements in the array
    BL average @ Call the average subroutine

    @ Print string and average value
    MOV R1, R0 @ Move average value to printf parameter R1
    LDR R0, =message_str @ Load address of the message string
    BL printf @ Call pico_printf

    B loop @ Loop forever

@ Subroutine average takes the parameters:
@ R0 - Memory address of the first element of the integer array
@ R1 - Number of integers in the array
@ R0 - Return value (integer average value)

average:
    MOVS R2, #0 @ Running total starts at zero

loop_add:
    LDR R3, [R0] @ Copy the number from the memory box into R3
    ADDS R2, R3 @ Add that number to the running total in R2
    ADDS R0, #4 @ Move the pointer to the next number
    SUBS R1, #1 @ One less loop out of 8
    CMP R1, #0
    BNE loop_add

    MOV R0, R2
    LSRS R0, #3 @ Divide total (R2) by 8, put the answer (45) into R0
    BX LR @ Return the answer in R0

.data
    .align 4
message_str:
    .asciz "Average value %d\n"

    .align 4
my_array:
    .word 10, 20, 30, 40, 50, 60, 70, 80
