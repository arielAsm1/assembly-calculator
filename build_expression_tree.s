[BITS 32]

global build_expression_tree

extern init_stack
extern dequeue
extern my_pop
extern my_push
extern malloc
extern is_operator_token
extern is_queue_empty
extern top

section .text
; [ebp - 4] -> stack pointer
; [ebp - 8] -> tmp
build_expression_tree:
    push ebp
    mov ebp, esp
    sub esp, 8

    push esi
    push edi
    push ebx 
    push ecx
    push edx

    mov esi, [ebp + 8] ; esi holds the postfix expression queue

    push 12
    call malloc
    add esp, 4

    push eax
    call init_stack
    add esp, 4

    mov [ebp - 4], eax ; [ebp - 4] holds the stack we will be working with

    .loop:
        ;dequeue token
        push esi
        call is_queue_empty
        add esp, 4

        cmp eax, 1
        je .done

        push esi
        call dequeue
        add esp, 4

        mov ebx, eax

        push ebx
        call is_operator_token
        add esp, 4

        cmp eax, 1
        je .handle_operator

        push 12
        call malloc
        add esp, 4

        mov edi, eax

        mov [edi], ebx ; node->token = token
        mov dword [edi + 4], 0 ; node->left = null
        mov dword [edi + 8], 0 ; node->right = null

        push edi
        push dword [ebp - 4]
        call my_push
        add esp, 8

        jmp .loop

        .handle_operator:
            push dword [ebp - 4]
            call my_pop
            add esp, 4

            mov edx, eax ; right child

            push dword [ebp - 4]
            call my_pop
            add esp, 4

            mov ecx, eax ; left child

            push 12
            call malloc
            add esp, 4

            mov edi, eax

            mov [edi], ebx ; node->token = token
            mov [edi + 4], ecx ; node->left = left
            mov [edi + 8], edx ; node->right = right

            push edi
            push dword [ebp - 4]
            call my_push
            add esp, 8

            jmp .loop

    .done:
        ; the last root is in the stack

        push dword [ebp - 4]
        call top
        add esp, 4

        mov eax, edi

        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi

        add esp, 8
        pop ebp
        ret
