[BITS 32]

global calculate
global itoa

extern is_digit
extern malloc


section .text
atoi:
    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx
    push ecx
    push edx

    mov esi, [ebp + 8]
    xor ebx, ebx ; ebx = result = 0

    .loop:
        mov al, [esi]

        cmp al, '0'
        jb .done

        cmp al, '9'
        ja .done

        sub al, '0'

        mov eax, ebx
        mov ecx, 10
        mul ecx
        mov ebx, eax

        xor eax, eax
        
        mov al, [esi]
        sub al, '0'
        add ebx, eax

        inc esi
        jmp .loop

    .done:
        mov eax, ebx

        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi

        pop ebp
        ret

itoa:
    push ebp
    mov ebp, esp

    push ebx
    push ecx
    push edx

    mov eax, [ebp + 8]
    mov ebx, 10
    mov ecx, 0

    .loop:
        inc ecx
        mov edx, 0
        div ebx
        push edx

        cmp eax, 0
        jne .loop

    push 32
    call malloc
    add esp, 4

    mov edx, 0

    .string_build:
        cmp  edx, ecx
        je .done

        pop ebx
        add ebx, '0'
        mov [eax + edx], bl

        inc edx

        jmp .string_build

        mov BYTE [eax + ecx], 0

    .done:
        pop edx
        pop ecx
        pop ebx

        pop ebp
        ret




calculate:
    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx
    push ecx
    push edx
    
    mov esi, [ebp + 8] ; esi = node pointer

    cmp esi, 0
    je .null_done

    mov eax, [esi] ; eax = esi->token

    push eax
    call is_digit
    add esp, 4

    cmp eax, 1
    je .handle_number

    mov eax, [esi + 4] ; eax = node->left
    
    push eax
    call calculate
    add esp, 4

    mov ebx, eax ; ebx = node->left->token

    mov eax, [esi + 8]

    push eax
    call calculate
    add esp, 4

    mov ecx, eax ; ebx = calculate(node->right)
    mov edx, [esi]
    mov dl, [edx]

    cmp dl, '+'
    je .op_add

    cmp dl, '-'
    je .op_sub

    cmp dl, '*'
    je .op_mul
    
    cmp dl, '/'
    je .op_div

    mov eax, 0
    jmp .done

    .op_add:
        mov eax, ebx
        add eax, ecx
        jmp .done
    
    .op_sub:
        mov eax, ebx
        sub eax, ecx
        jmp .done

    .op_mul:
        mov eax, ebx
        mul ecx
        jmp .done

    .op_div:
        cmp ecx, 0
        je .div_by_zero
        mov eax, ebx
        xor edx, edx
        div ecx 
        jmp .done
    
    .div_by_zero:
        mov eax, 0
        jmp .done

    .handle_number:
        mov eax, [esi]
        push eax
        call atoi
        add esp, 4

    .done:
        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi

        pop ebp
        ret

    .null_done:
        mov eax, 0
        jmp .done
