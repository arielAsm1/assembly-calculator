[BITS 32]

extern malloc
extern free
extern init_stack
extern my_push
extern my_pop
extern top

global _start

section .data
    str1 db "first", 0
    str2 db "second", 0
    newline db 10, 0

section .text
_start:
    ; allocate 12 bytes for stack struct (3 * 4 bytes)
    push 12
    call malloc
    add esp, 4
    mov ebx, eax        ; ebx = stack pointer

    ; init_stack(stack)
    push ebx
    call init_stack
    add esp, 4

    ; push(stack, "first")
    push str1
    push ebx
    call my_push
    add esp, 8

    ; push(stack, "second")
    push str2
    push ebx
    call my_push
    add esp, 8

    ; pop second
    push ebx
    call my_pop
    add esp, 4

    push eax

    ; pop first
    push ebx
    call my_pop
    add esp, 4

    push eax

    ; print second
    mov edx, 6
    mov ecx, [esp + 4]
    mov ebx, 1
    mov eax, 4
    int 80h

    ; newline
    mov edx, 1
    mov ecx, newline
    mov ebx, 1
    mov eax, 4
    int 80h

    ; print first
    mov edx, 5
    mov ecx, [esp]
    mov ebx, 1
    mov eax, 4
    int 80h

    ; newline
    mov edx, 1
    mov ecx, newline
    mov ebx, 1
    mov eax, 4
    int 80h

    add esp, 8

    mov eax, 1
    int 80h

