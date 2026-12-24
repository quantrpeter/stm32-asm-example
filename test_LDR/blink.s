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
    ldrh r2, [r1, #1]
    mov r3, #0x7d
    strb r3, [r1]

    @ call func1
    bl  func1

fillMemory:
    ldr r1,=data1
    mov r3, #0
fillMemory2:
    strb r3, [r1], #1
    add r3, r3, #1
    cmp r3, #0xff
    bne fillMemory2

    mov r3, #0
testZeroBranch:
    cbz r3, testZeroBranch

func1:
    add r2,r2,#1
    bx lr

repeat:
    b    repeat

.thumb_func
fault:
    b    fault

.section .mydata, "aw", %progbits
.word 0x1122aabb
