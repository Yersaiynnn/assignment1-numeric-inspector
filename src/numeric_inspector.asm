section .data
    first_number dq 125
    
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