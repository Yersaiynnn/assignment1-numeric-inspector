section .data 

    byte_value    db 0x2A
    word_value    dw 0x1234
    dword_value   dd 0x12345678
    qword_value   dq 0x1122334455667788

    first_number  dq 125
    second_number dq 8
    signed_number dq -37

    MULTIPLIER equ 3

section .bss
    stored_number resq 1

section .text
global main

main:
    push rbp
    mov rbp, rsp
    mov rax, [rel first_number]
    mov [rel stored_number], rax

    xor eax, eax
    pop rbp
    ret