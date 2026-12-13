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
; Part B - Stored values
    stored_byte   resq 1
    stored_word   resq 1
    stored_dword  resq 1
    stored_qword  resq 1
    stored_first  resq 1
    stored_second resq 1

; Part C - Arithmetic results

    addition_result      resq 1
    subtraction_result   resq 1
    multiplication_result resq 1

    division_quotient    resq 1
    division_remainder   resq 1

    signed_result        resq 1
section .text
global main

main:
    push rbp
    mov rbp, rsp
    
    ; Part B - Task 1: Load values into registers
    
    movzx rax, byte [rel byte_value]
    movzx rcx, word [rel word_value]
    mov edx, [rel dword_value]
    mov r8, [rel qword_value]
    mov r9, [rel first_number]
    mov r10, [rel second_number]

    ; Part B - Task 2: Store values in memory

    mov [rel stored_byte], rax
    mov [rel stored_word], rcx
    mov [rel stored_dword], rdx
    mov [rel stored_qword], r8
    mov [rel stored_first], r9
    mov [rel stored_second], r10
    
    ; Addition
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    add rax, rcx
    mov [rel addition_result], rax

    ; Subtraction
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    sub rax, rcx
    mov [rel subtraction_result], rax

    ; Multiplication
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    imul rax, rcx
    mov [rel multiplication_result], rax

    ; Unsigned division
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    xor rdx, rdx
    div rcx

    mov [rel division_quotient], rax
    mov [rel division_remainder], rdx

    ; Signed addition
    mov rax, [rel signed_number]
    mov rcx, [rel second_number]
    add rax, rcx
    mov [rel signed_result], rax

    xor eax, eax
    pop rbp
    ret
