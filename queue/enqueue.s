[BITS 32]

global enqueue
extern malloc
extern free

section .text

enqueue:
    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx
    push ecx
    push edx

    mov esi, [ebp + 8]       ; q pointer
    mov edi, [ebp + 12]      ; val (input string)

    ; strlen(val)
    mov ecx, edi
    xor eax, eax

    strlen_loop:
        mov bl, [ecx + eax]
        cmp bl, 0
        je strlen_done
        inc eax
        jmp strlen_loop

    strlen_done:
        inc eax                  ; include null terminator

    ; malloc string buffer
    push eax
    call malloc
    add esp, 4
    cmp eax, 0
    je fail
    push eax                 ; save string pointer on stack
    mov ebx, eax             ; ebx = new string buffer

    ; strcpy(val, to new allocated buffer)
    mov ecx, edi             ; src
    mov edx, ebx             ; dest

    copy_loop:
        mov al, [ecx]
        mov [edx], al
        cmp al, 0
        je copy_done
        inc ecx
        inc edx
        jmp copy_loop

    copy_done:
        ; if q->size == q->capacity -> resize
        mov eax, [esi + 16]      ; size
        cmp eax, [esi + 12]      ; capacity
        jne no_resize

    ; resizing: new capacity = 2 * old or 1 if 0
    mov eax, [esi + 12]
    cmp eax, 0
    jne double_cap
    mov eax, 1
    jmp alloc_resize

    double_cap:
        shl eax, 1

    alloc_resize:
        push eax                 ; save new_capacity on stack
        mov ecx, eax
        mov edx, 4
        mul edx                  ; eax = new_capacity * 4
        push eax
        call malloc
        add esp, 4
        cmp eax, 0
        je fail
        mov ebx, eax             ; ebx = new_data buffer

    ; copy old elements to new buffer
    xor ecx, ecx             ; i = 0

    copy_old_loop:
        mov eax, [esi + 16]      ; size
        cmp ecx, eax
        jge copy_done2

        mov eax, [esi + 4]       ; front
        add eax, ecx
        xor edx, edx
        mov edi, [esi + 12]      ; old capacity
        cmp edi, 0
        je fail
        div edi                  ; edx = (front + i) % capacity

        mov eax, [esi]           ; old data pointer
        mov eax, [eax + edx*4]   ; element to copy
        mov [ebx + ecx*4], eax   ; new_data[i] = old_data[...]
        inc ecx
        jmp copy_old_loop

    copy_done2:
        ; free old buffer
        mov eax, [esi]
        cmp eax, 0
        je skip_free
        push eax
        call free
        add esp, 4

    skip_free:
        mov [esi], ebx           ; q->data = new_data

    pop eax                  ; restore new_capacity
    mov [esi + 12], eax      ; q->capacity = new_capacity

    mov dword [esi + 4], 0   ; q->front = 0
    mov eax, [esi + 16]      ; size
    xor edx, edx
    div dword [esi + 12]
    mov [esi + 8], edx       ; q->back = size % capacity

    no_resize:
        mov ecx, [esi + 8]       ; back index
        mov ebx, [esi]           ; data array pointer

        pop eax                  ; restore copied string pointer
        mov [ebx + ecx*4], eax   ; data[back] = string pointer

        ; back = (back + 1) % capacity
        inc ecx
        xor edx, edx
        mov eax, ecx
        mov ebx, [esi + 12]      ; capacity
        cmp ebx, 0
        je zero_capacity
        div ebx
        mov [esi + 8], edx
        jmp update_size

    zero_capacity:
        mov dword [esi + 8], 0

    update_size:
        mov eax, [esi + 16]
        inc eax
        mov [esi + 16], eax      ; size++

    mov eax, 1               ; return 1
    jmp done

    fail:
        xor eax, eax             ; return 0

    done:
        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi
        pop ebp
        ret
