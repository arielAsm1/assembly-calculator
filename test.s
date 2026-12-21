[BITS 32]

global _start

extern malloc
extern shunting_yard
extern init_queue
extern tokenizer
extern build_expression_tree
extern calculate
extern itoa

section .data
    newline db 10, 0

expression:
    db 20 dup(0)


section .text
_start:
    push 20
    call malloc
    add esp, 4

    mov ebx, eax

    push ebx
    call init_queue
    add esp, 4

    push ebx

    mov ebx, 0
    mov ecx, expression
    mov edx, 20
    mov eax, 3
    int 80h

    pop ebx

    push expression
    call tokenizer
    add esp, 4

    push ebx
    push eax
    call shunting_yard
    add esp, 8

    push eax
    call build_expression_tree
    add esp, 4

    push eax
    call calculate
    add esp, 4

    push eax
    call itoa
    add esp, 4

    mov ecx, eax

    mov eax, 4
    mov ebx, 1
    mov edx, 10
    int 80h
    
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 80h

    jmp _start