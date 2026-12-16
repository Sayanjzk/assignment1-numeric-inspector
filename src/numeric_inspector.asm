%include "io64.inc"

section .data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37

    MULTIPLIER equ 3

section .bss
    stored_byte     resq 1
    stored_word     resq 1
    stored_dword    resq 1
    stored_qword    resq 1
    stored_first    resq 1
    stored_second   resq 1
    sum_result      resq 1
    sub_result      resq 1
    mul_result      resq 1
    div_quotient    resq 1
    div_remainder   resq 1
    signed_result   resq 1

section .text
global main

main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [rel byte_value]
    mov [rel stored_byte], rax
    movzx rax, word [rel word_value]
    mov [rel stored_word], rax

    mov eax, dword [rel dword_value]
    mov [rel stored_dword], rax

    mov rax, [rel qword_value]
    mov [rel stored_qword], rax

    mov r8, [rel first_number]
    mov [rel stored_first], r8

    mov r9, [rel second_number]
    mov [rel stored_second], r9

    mov rax, r8
    add rax, r9
    mov [rel sum_result], rax

    mov rax, r8
    sub rax, r9
    mov [rel sub_result], rax

    mov rax, r8
    imul rax, r9
    mov [rel mul_result], rax

    mov rax, r8
    xor edx, edx
    div r9
    mov [rel div_quotient], rax
    mov [rel div_remainder], rdx

    mov rax, [rel signed_number]
    add rax, r9
    mov [rel signed_result], rax

    PRINT_DEC 8, [sum_result]
    NEWLINE
    PRINT_DEC 8, [sub_result]
    NEWLINE
    PRINT_DEC 8, [mul_result]
    NEWLINE
    PRINT_DEC 8, [div_quotient]
    NEWLINE
    PRINT_DEC 8, [div_remainder]
    NEWLINE
    PRINT_DEC 8, [signed_result]
    NEWLINE

    xor eax, eax
    ret
