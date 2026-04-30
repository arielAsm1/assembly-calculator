[BITS 32]

global top

section .text

top:
    push ebp
    mov ebp, esp

    push ecx

    mov eax, [ebp + 8]     ; eax = s (stack pointer)
    mov ecx, [eax + 4]     ; ecx = s->size
    cmp ecx, 0
    je return_null         ; if size == 0 -> return null

    dec ecx                ; ecx = size - 1
    mov edx, [eax]         ; edx = s->data
    mov eax, [edx + ecx*4] ; eax = data[size - 1]
    jmp done

    return_null:
        mov eax, 0

    done:
        pop ecx

        pop ebp
        ret
