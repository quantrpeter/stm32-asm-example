.syntax unified
.cpu cortex-m4
.thumb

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
    ldr r1,=data1
    ldr r2, [r1]
    mov r3, #0x7d
    strb r3, [r1]

repeat:
    b    repeat

.thumb_func
fault:
    b    fault

.section .mydata, "aw", %progbits
.word 0x1122aabb
