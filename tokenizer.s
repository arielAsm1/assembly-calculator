[BITS 32]

global tokenizer

extern malloc
extern is_operator_token

section .text
tokenizer:
    push ebp
    mov ebp, esp

    push ebx
    push esi
    push edi

    mov esi, [ebp + 8]        ; esi = expr (char*)

    push    256
    call    malloc
    add     esp, 4
    mov     edi, eax              ; edi = tokens array (char**)
    mov     ebx, eax
    xor     ecx, ecx              ; ecx = token count

    next_char:
        mov al, [esi]

        cmp al, 0
        je done

        ; skip spaces and newlines
        cmp al, ' '
        je skip_space

        cmp al, 10
        je skip_space


        ; if digit 
        cmp al, '0'
        jb operator

        cmp al, '9'
        ja operator

        xor edx, edx

    count_digits:
        mov al, [esi + edx]

        cmp al, '0'
        jb digits_done

        cmp al, '9'
        ja digits_done

        inc edx
        jmp count_digits

    digits_done:
        mov eax, edx
        inc eax

        push eax
        call malloc
        add esp, 4

        mov dword [edi + ecx*4], eax   ; tokens[ecx] = buf
        mov ebp, eax                   ; ebp = dest

    ; copy digits (edx = length, esi = src)
        mov ebx, edx                   ; ebx = remaining count
    copy_loop:
        cmp ebx, 0
        je copy_done

        mov al, [esi]
        mov [ebp], al

        inc ebp
        inc esi
        dec ebx

        jmp copy_loop

    copy_done:
        mov byte [ebp], 0

        inc ecx                        ; next token slot
        jmp next_char

    operator:
        lea edx, [esi]                 ; address of current char

        push edx
        call is_operator_token
        add esp, 4
        
        cmp eax, 1
        je single_char

        mov al, [esi]

        cmp al, '('
        je single_char

        cmp al, ')'
        je single_char

    single_char:
        push 2
        call malloc
        add esp, 4

        mov dword [edi + ecx*4], eax
        mov dl, [esi]
        mov [eax], dl
        mov byte [eax + 1], 0
        inc ecx
        inc esi
        jmp next_char

    skip_space:
        inc esi
        jmp next_char

        done:
        mov dword [edi + ecx*4], 0     ; null
        mov eax, edi                  ; return pointer to tokens array

        pop edi
        pop esi
        pop ebx
        pop ebp
        ret
