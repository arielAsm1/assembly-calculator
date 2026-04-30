[BITS 32]

global _start

extern malloc
extern free

section .data
    msg db 'hi', 0

section .text
_start:
    push 3
    call malloc
    add esp, 4
    

    push 4
    call malloc
    add esp, 4
    
    push 10
    call malloc
    add esp, 4

    mov eax, 1
    int 80h
