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
    stored_byte   resq 1
    stored_word   resq 1
    stored_dword  resq 1
    stored_qword  resq 1
    stored_first  resq 1
    stored_second resq 1

section .text
global main

main:
    push rbp
    mov rbp, rsp
    
    movzx rax, byte [rel byte_value]
    movzx rcx, word [rel word_value]
    mov edx, [rel dword_value]
    mov r8, [rel qword_value]
    mov r9, [rel first_number]
    mov r10, [rel second_number]

    mov [rel stored_byte], rax
    mov [rel stored_word], rcx
    mov [rel stored_dword], rdx
    mov [rel stored_qword], r8
    mov [rel stored_first], r9
    mov [rel stored_second], r10


    xor eax, eax
    pop rbp
    ret