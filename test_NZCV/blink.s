.syntax unified
.cpu cortex-m4
.thumb

.equ RCC_AHB1ENR, 0x40023830
.equ GPIOC,       0x40020800
.equ MODER,       0x00
.equ BSRR,        0x18
.equ LED,         (1 << 13)
.equ DELAY_COUNT, 250000

.section .vectors, "a", %progbits
.word stack_top
.word reset_handler
.rept 14
    .word fault
.endr

.text
.global reset_handler
.thumb_func
reset_handler:
    ldr  r0, =RCC_AHB1ENR
    ldr  r1, [r0]
    orr  r1, r1, #(1 << 2)         @ Enable GPIOC's clock.
    str  r1, [r0]
    ldr  r1, [r0]                  @ Allow the clock enable to take effect.

    ldr  r0, =GPIOC
    movw r3, #LED
    lsl  r4, r3, #16               @ BSRR upper half drives the pin low.
    str  r3, [r0, #BSRR]           @ Drive PC13 high (LED off) before output mode.
    ldr  r1, [r0, #MODER]
    bic  r1, r1, #(3 << 26)
    orr  r1, r1, #(1 << 26)        @ PC13 mode = 01 (output).
    str  r1, [r0, #MODER]

    mov  r5, #5          @ counter = 5 (use r5 so r0 = GPIOC isn't overwritten)
loop:
    @ ... loop body ...
    subs r5, r5, #1      @ r5 = r5 - 1, and update NZCV flags in xPSR/APSR
                         @ change subs to sub, the led will never blink since forever looping
    bne  loop            @ branch if Z == 0 (result was NOT zero)

led_on:
    str  r4, [r0, #BSRR]           @ PC13 low: LED on.
    bl   delay
led_off:
    str  r3, [r0, #BSRR]           @ PC13 high: LED off.
    bl   delay
    b    led_on

.thumb_func
delay:
    ldr  r2, =DELAY_COUNT
1:
    subs r2, r2, #1
    bne  1b
    bx   lr

.thumb_func
fault:
    b    fault

.data
    .ascii "peter1"
    .ascii "peter2"
    .asciz "peter3"
    .asciz "peter4"
    