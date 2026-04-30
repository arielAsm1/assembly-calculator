[BITS 32]

global init_queue

section .text

init_queue:
    push ebp
    mov ebp, esp

    mov esi, dword [ebp + 8]   ; q

    mov dword [esi], 0         ; q->data = null
    mov dword [esi + 4], 0     ; q->front = 0
    mov dword [esi + 8], 0     ; q->back = 0
    mov dword [esi + 12], 0    ; q->capacity = 0
    mov dword [esi + 16], 0    ; q->size = 0

    pop ebp
    ret
