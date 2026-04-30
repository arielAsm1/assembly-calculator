[BITS 32]
global request_more_memory
global top_chunk

extern flags

section .data
top_chunk: dd 0

section .text
request_more_memory:
    push eax
    push ebx
    push esi

    mov eax, 45
    mov ebx, 0
    int 80h
    mov esi, eax

    add eax, 4096
    mov ebx, eax
    mov eax, 45
    int 80h

    cmp eax, esi
    jbe fail

    mov [top_chunk], esi

    mov eax, 4096
    sub eax, 12
    mov dword [esi + 0], eax   ; chunk size
    mov dword [esi + 4], 0     ; used = 0
    mov dword [esi + 8], 1     ; prev_used = true

    pop esi
    pop ebx
    pop eax

    mov eax, 1
    ret


fail:
    pop esi
    pop ebx
    pop eax

    mov eax, 0
    ret
