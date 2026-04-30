[BITS 32]

global init_stack

section .text

init_stack:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]     ; eax = pointer to struct stack_s

    mov dword [eax], 0     ; s->data = null
    mov dword [eax + 4], 0 ; s->size = 0
    mov dword [eax + 8], 0 ; s->capacity = 0

    pop ebp
    ret
