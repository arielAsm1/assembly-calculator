[BITS 32]

extern free
global free_queue

section .text

free_queue:
    push ebp
    mov ebp, esp
    push esi

    mov esi, [ebp+8]          ; esi = q

free_loop:
    mov eax, dword [esi + 16] ; q->size
    cmp eax, 0
    je done_free

    ; dequeue
    mov edx, dword [esi + 4]  ; q->front
    mov ecx, dword [esi + 12] ; q->capacity
    mov eax, dword [esi]      ; q->data
    mov eax, dword [eax + edx*4] ; data[front]

    push eax
    call free
    add esp, 4

    ; update front and size
    mov eax, dword [esi + 4]  ; front
    add eax, 1

    mov edx, 0                ; clear edx before div
    mov ecx, dword [esi + 12] ; capacity

    cmp ecx, 0
    je skip_div

    div ecx                   ; eax / ecx
    mov dword [esi + 4], edx  ; front = remainder
    jmp cont

skip_div:
    mov dword [esi + 4], 0

cont:
    dec dword [esi + 16]      ; size--
    jmp free_loop

done_free:
    mov eax, dword [esi]      ; q->data
    cmp eax, 0
    je skip_free

    push eax
    call free
    add esp, 4

skip_free:
    mov dword [esi], 0
    mov dword [esi + 4], 0
    mov dword [esi + 8], 0
    mov dword [esi + 12], 0
    mov dword [esi + 16], 0

    pop esi
    pop ebp
    ret
