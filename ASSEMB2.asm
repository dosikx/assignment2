section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    numbers     dq 10, 20, 30, 40, 50

    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    res_direct      resq 1
    res_indirect    resq 1
    res_based_idx   resq 1
    res_num_1       resq 1
    res_num_2       resq 1
    res_num_4       resq 1

    res_zf          resq 1
    res_cf_sf       resw 1
    res_of          resb 1

    res_and         resb 1
    res_or          resb 1
    res_xor         resb 1
    res_not         resb 1

section .text
global main

main:
    mov rbp, rsp

    ; Task 1 - Register Assignment
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    ; Task 2 - Register Relationships
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    ; Addressing Part A - Register and Immediate
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; Addressing Part B Task 1 - Direct Memory Addressing
    mov rax, [numbers]
    mov [res_direct], rax

    ; Addressing Part B Task 2 - Register Indirect Addressing
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [res_indirect], rax

    ; Addressing Part B Task 3 - Based-Indexed Addressing
    lea rbx, [numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [res_based_idx], rax

    ; Addressing Part B Task 4 - Displacement and Indexed Addressing
    mov rax, [numbers + 1*8]
    mov [res_num_1], rax

    mov rcx, 2
    mov rax, [numbers + rcx*8]
    mov [res_num_2], rax

    mov rax, [numbers + 4*8]
    mov [res_num_4], rax

    ; Flags Part A - Zero Flag (ZF)
    mov rax, 25
    sub rax, 25
    mov [res_zf], rax

    ; Flags Part B & C - Carry Flag (CF) and Sign Flag (SF)
    mov ax, 3
    sub ax, 5
    mov [res_cf_sf], ax

    ; Flags Part D - Overflow Flag (OF)
    mov al, 127
    add al, 1
    mov [res_of], al

    ; Bitwise Part A - AND
    mov al, [bit_a]
    and al, [bit_b]
    mov [res_and], al

    ; Bitwise Part B - OR
    mov al, [bit_a]
    or al, [bit_b]
    mov [res_or], al

    ; Bitwise Part C - XOR
    mov al, [bit_a]
    xor al, [bit_b]
    mov [res_xor], al

    ; Bitwise Part D - NOT
    mov al, [bit_a]
    not al
    mov [res_not], al

    xor eax, eax
    ret