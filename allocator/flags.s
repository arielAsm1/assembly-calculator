[BITS 32]

global set_used_flag
global set_prev_used_flag
extern top_chunk

section .text

set_used_flag:
    push ebp
    mov ebp, esp

    push ecx
    push ebx

    mov eax, [ebp + 8]   ; eax = chunk pointer
    mov ebx, [ebp + 12]
    mov ecx, 1
    mov [eax + 4], ecx   ; set used_flag to 1
    add ebx, 12
    mov [eax], ebx

    pop ebx
    pop ecx

    pop ebp
    ret

set_prev_used_flag:
    push ebp
    mov ebp, esp

    push eax
    push ecx

    mov eax, [ebp + 8]       ; eax = chunk pointer
    mov ecx, 1
    mov [eax + 8], ecx       ; set prev_used_flag to 1

    pop ecx
    pop eax
    pop ebp
    ret
