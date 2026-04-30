extern malloc
extern free

global my_push

section .text
my_push:
    push ebp
    mov ebp, esp
    push esi
    push edi
    push ebx
    push ecx
    push edx

    mov esi, [ebp + 8]      ; esi = struct stack_s * s
    mov edi, [ebp + 12]     ; edi = const char * val

    ; ------------------------------
    ; resize if needed
    ; ------------------------------

    mov eax, [esi + 4]      ; eax = s->size
    mov ebx, [esi + 8]      ; ebx = s->capacity
    cmp eax, ebx
    jne skip_resize

    ; if (capacity == 0)
    cmp ebx, 0
    je set_new_cap_to_1

    ; else new_cap = 2 * capacity
    mov eax, ebx            ; eax = capacity
    mov ecx, 2
    mul ecx                 ; eax = eax * 2
    jmp alloc_new

    set_new_cap_to_1:
        mov eax, 1              ; new_cap = 1

    alloc_new:
        mov ebx, eax            ; ebx = new_cap
        mov eax, ebx
        mov ecx, 4
        mul ecx                 ; eax = new_cap * sizeof(char*)
        push eax                ; push bytes to malloc
        call malloc
        add esp, 4
        cmp eax, 0
        je fail

    mov edx, eax            ; edx = new_data
    mov ecx, 0              ; i = 0

    copy_loop:
        mov eax, [esi + 4]      ; eax = size
        cmp ecx, eax
        jge copy_done

        mov eax, [esi]          ; eax = old_data
        mov eax, [eax + ecx*4]  ; eax = old_data[i]
        mov [edx + ecx*4], eax  ; new_data[i] = old_data[i]
        inc ecx
        jmp copy_loop

    copy_done:
        mov eax, [esi]          ; old_data
        cmp eax, 0
        je skip_free
        push eax
        call free
        add esp, 4

    skip_free:
        mov [esi], edx          ; s->data = new_data
        mov [esi + 8], ebx      ; s->capacity = new_cap

    skip_resize:
        ; ------------------------------
        ; strlen(val)
        ; ------------------------------
        mov ecx, edi            ; ecx = val
        xor eax, eax

    strlen_loop:
        cmp byte [ecx + eax], 0
        je strlen_done
        inc eax
        jmp strlen_loop

    strlen_done:
        inc eax                 ; strlen + 1 (null terminator)

        ; ------------------------------
        ; malloc(strlen + 1)
        ; ------------------------------
        push eax
        call malloc
        add esp, 4
        test eax, eax
        je fail

        mov ebx, eax            ; ebx = new string buffer
        mov ecx, edi            ; ecx = src (val)
        mov edx, ebx            ; edx = dst (malloced string)

    copy_str:
        mov al, [ecx]
        mov [edx], al
        cmp al, 0
        je copy_str_done
        inc ecx
        inc edx
        jmp copy_str

    copy_str_done:
        ; ------------------------------
        ; s->data[s->size] = new string
        ; ------------------------------
        mov ecx, [esi + 4]      ; ecx = size
        mov edx, [esi]          ; edx = data
        mov [edx + ecx*4], ebx  ; data[size] = new string

        ; s->size++
        inc ecx
        mov [esi + 4], ecx

    fail:
        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi
        pop ebp
        ret
