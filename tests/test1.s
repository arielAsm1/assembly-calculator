extern malloc
extern init_queue
extern enqueue
extern dequeue
extern free_queue

global _start

section .data
msg1 db "hi1", 0
msg2 db "hi2", 0
msg3 db "hi3", 0
msg4 db "hi4", 0
msg5 db "hi5", 0

nl db 10       ; newline character

section .text
_start:
    push 20
    call malloc
    add esp, 4
    mov ebx, eax            ; queue pointer

    ; initialize queue
    push ebx
    call init_queue
    add esp, 4

    ; enqueue hi1
    push msg1
    push ebx
    call enqueue
    add esp, 8

    ; enqueue hi2
    push msg2
    push ebx
    call enqueue
    add esp, 8

    ; enqueue hi3
    push msg3
    push ebx
    call enqueue
    add esp, 8

    ; dequeue hi1
    push ebx
    call dequeue
    add esp, 4
    push ebx
    
    ; dequeue hi2
    push ebx
    call dequeue
    add esp, 4

    ; dequeue hi3
    push ebx
    call dequeue
    add esp, 4

    ; enqueue hi4
    push msg4
    push ebx
    call enqueue
    add esp, 8

    push msg5
    push ebx
    call enqueue
    add esp, 8

    mov eax, 1
    int 80h
