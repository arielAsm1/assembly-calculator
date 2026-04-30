[BITS 32]
global malloc

extern alignment
extern insert_to_bin
extern remove_from_bin
extern find_fit
extern request_more_memory
extern top_chunk
extern set_prev_used_flag
extern set_used_flag

section .text

malloc:
    push ebp
    mov ebp, esp

    push ebx
    push ecx
    push edx
    push esi
    push edi

    ; align requested size
    mov eax, [ebp + 8]
    push eax
    call alignment
    add esp, 4
    mov esi, eax  ; aligned size

    mov eax, [top_chunk]
    cmp eax, 0
    jne skip_request

    call request_more_memory
    cmp eax, 0
    je return_null

skip_request:
    push esi
    call find_fit
    add esp, 4
    cmp eax, 0
    je use_top_chunk

    ; Found chunk in bin
    mov edi, eax
    push edi
    call remove_from_bin
    add esp, 4

    mov ecx, [edi + 0]   ; chunk size
    mov eax, ecx
    sub eax, esi
    cmp eax, 16
    jb no_split

    ; Split
    mov ebx, edi
    add ebx, esi
    add ebx, 12

    mov [ebx + 0], eax
    mov dword [ebx + 8], 1  ; prev_used = 1

    mov [edi + 0], esi

    push ebx
    call insert_to_bin
    add esp, 4

no_split:
    push esi
    push edi
    call set_used_flag
    add esp, 8

    mov eax, edi
    add eax, 12
    jmp done

use_top_chunk:
    mov ebx, [top_chunk]
    mov ecx, [ebx + 0]
    mov edi, ebx

    mov eax, ecx
    sub eax, esi
    sub eax, 12
    cmp eax, 16
    jl dont_split_top

    ; Split top
    mov ebx, edi
    add ebx, esi
    add ebx, 12

    mov [top_chunk], ebx
    mov [ebx + 0], eax
    mov dword [ebx + 8], 1

    mov [edi + 0], esi

    push esi
    push edi
    call set_used_flag
    add esp, 8

    mov eax, edi
    add eax, 12
    jmp done

dont_split_top:
    mov eax, edi
    push esi
    push edi
    call set_used_flag
    add esp, 8

    add eax, 12
    jmp done

request_more_memory_again:
    call request_more_memory
    cmp eax, 0
    je return_null
    jmp use_top_chunk

return_null:
    xor eax, eax

done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop ebp
    ret
