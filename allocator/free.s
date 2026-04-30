[BITS 32]

global free

extern insert_to_bin
extern set_prev_used_flag

section .text
free:
    push ebp
    mov ebp, esp

    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov eax, [ebp + 8]
    cmp eax, 0
    je done

    sub eax, 12
    mov esi, eax

    mov ecx, [esi + 0] ; get chunk size

    mov dword [esi + 4], 0 ; clear used flag

    ; update prev_used flag of next chunk
    mov edx, esi
    add edx, ecx
    push edx
    call set_prev_used_flag
    add esp, 4

    push esi
    call insert_to_bin
    add esp, 4

done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    pop ebp
    ret
