.global lab1
.syntax unified

#define A  #8
#define B  #4
#define C  #2

lab1:
    push {lr}

    mov r0, A
    mov r1, B
    mov r2, C

    bl calc_function

    pop {pc}


calc_function:
    push {r3, r4, r5, lr}


    // r3 = (a - b)
    sub r3, r0, r1

    // r3 = (a - b) * 3
    mov r4, #3
    mul r3, r3, r4

    // r5 = 2^c  (1 << c)
    mov r5, #1
    lsl r5, r5, r2

    // r0 = result
    add r0, r3, r5

    pop {r3, r4, r5, pc}

