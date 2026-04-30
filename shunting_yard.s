[BITS 32]

global shunting_yard
global is_operator_token
global get_precedence
global is_digit

extern malloc
extern enqueue
extern dequeue 
extern my_push
extern my_pop
extern init_stack
extern top
extern is_stack_empty

section .text
is_operator_token:
    push ebp
    mov ebp, esp
    
    push ebx

    mov ebx, [ebp + 8]

    mov bl, [ebx]

    cmp bl, '+'
    je .success

    cmp bl, '-'
    je .success

    cmp bl, '*'
    je .success

    cmp bl, '/'
    je .success

    mov eax, 0
    jmp .done 

    .success:
        mov eax, 1

    .done:
        pop ebx

        pop ebp
        ret


get_precedence:
    push ebp
    mov ebp, esp

    push ebx

    mov ebx, [ebp + 8]

    mov bl, [ebx]

    cmp bl, '+'
    je .prec1

    cmp bl, '-'
    je .prec1

    cmp bl, '*'
    je .prec2

    cmp bl, '/'
    je .prec2

    .prec1:
        mov eax, 1
        jmp .done 

    .prec2:
        mov eax, 2

    .done:
        pop ebx
        
        pop ebp
        ret
    
is_digit:
    push ebp
    mov ebp, esp

    push ebx

    mov ebx, [ebp + 8]

    mov bl, [ebx]

    cmp bl, '9'
    ja .fail

    cmp bl, '0'
    jb .fail

    mov eax, 1
    jmp .done

    .fail:
        mov eax, 0

    .done:
        pop ebx

        pop ebp
        ret

; [ebp-4] -> operator stack pointer
; [ebp-8] -> pointer to string o1
; [ebp-12] -> pointer to string o2
; [ebp-16] -> o1 precedence
; [ebp-20] -> o2 precednece
; [ebp-24] -> tmp
shunting_yard:
    push ebp
    mov ebp, esp
    sub esp, 24

    push esi
    push edi
    push edx
    push ecx
    push ebx

    xor ecx, ecx

    mov edi, [ebp + 8]  ; expression pointer
    mov esi, [ebp + 12] ; output queue pointer
    
    push 12
    call malloc
    add esp, 4

    push eax
    call init_stack
    add esp, 4

    mov [ebp - 4], eax

    .while_loop:
        mov eax, [edi + ecx*4]
        mov [ebp - 8], eax ; storing o1

        cmp eax, 0
        je .finish_main_loop

        push eax
        call is_digit
        add esp, 4

        cmp eax, 1
        je .enqueue_o1_to_queue

        mov eax, [ebp - 8]

        push eax
        call is_operator_token
        add esp, 4

        cmp eax, 1
        je .handle_operator

        mov eax, [ebp - 8]
        mov bl, [eax]

        cmp bl, '('
        je .handle_left_parentheses

        cmp bl, ')'
        je .handle_right_parentheses

        .enqueue_o1_to_queue:
            push dword [ebp - 8]
            push esi
            call enqueue
            add esp, 8

            jmp .next_token

        .handle_operator:
            .operator_while:
                push dword [ebp - 4]
                call is_stack_empty
                add esp, 4

                cmp eax, 1
                je .push_operator
                
                push dword [ebp - 4]
                call top
                add esp, 4

                mov [ebp - 12], eax ; save o2 into the locals

                mov bl, [eax]

                cmp bl, '('
                je .push_operator

                push dword [ebp - 8]
                call get_precedence
                add esp, 4

                mov [ebp - 16], eax ; save o1 precedence in the locals

                push dword [ebp - 12]
                call get_precedence
                add esp, 4

                mov [ebp - 20], eax ; save o2 precedence in the locals

                cmp eax, [ebp - 16]
                jl .push_operator

                .pop_operator_to_queue:
                    push dword [ebp - 4]
                    call my_pop
                    add esp, 4

                    push eax
                    push esi
                    call enqueue
                    add esp, 8

                jmp .operator_while
            
            .push_operator:
                push dword [ebp - 8]
                push dword [ebp - 4]
                call my_push
                add esp, 8

                jmp .next_token
                
        .handle_left_parentheses:
            jmp .push_operator

        .handle_right_parentheses:
            .parentheses_while:
                push dword [ebp - 4]
                call top
                add esp, 4

                mov bl, [eax]

                cmp bl, '('
                je .discard_parentheses

                push dword [ebp - 4]
                call my_pop
                add esp, 4

                push eax
                push esi
                call enqueue
                add esp, 8

                jmp .parentheses_while
        
        .discard_parentheses:
            push dword [ebp - 4]
            call my_pop
            add esp, 4

            jmp .next_token

        .next_token:
            inc ecx
            jmp .while_loop
            
    .finish_main_loop:
        push dword [ebp - 4]
        call is_stack_empty
        add esp, 4

        cmp eax, 1
        je .done

        push dword [ebp - 4]
        call my_pop
        add esp, 4

        push eax
        push esi
        call enqueue
        add esp, 8

        jmp .finish_main_loop

    .done:
        mov eax, esi

        pop edx
        pop ecx
        pop ebx
        pop edi
        pop esi

        add esp, 24
        pop ebp
        ret