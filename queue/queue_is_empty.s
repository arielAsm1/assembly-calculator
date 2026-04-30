[BITS 32]

global is_queue_empty

section .text

is_queue_empty:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]     ; eax = pointer
    mov eax, [eax + 16]
    cmp eax, 0
    jne not_empty         ; if size != 0, return 0

    mov eax, 1             ; size == 0, return 1
    jmp done

    not_empty:
        mov eax, 0

    done:
        pop ebp
        ret
