[BITS 32]

global my_pop

section .text
    my_pop:
        push ebp
        mov ebp, esp

        push ecx
        push edx

        mov eax, [ebp + 8]     ; eax = s
        mov ecx, [eax + 4]     ; ecx = s->size
        cmp ecx, 0
        je return_null         ; if size == 0 -> return null

        dec ecx
        mov [eax + 4], ecx     ; s->size--

        mov edx, [eax]         ; edx = s->data
        mov eax, [edx + ecx*4] ; eax = data[size - 1]
        jmp done

        return_null:
            mov eax, 0

    done:   
        pop edx
        pop ecx

        pop ebp
        ret
