[BITS 32]

global insert_to_bin
global remove_from_bin
global find_fit

section .data
free_list_head: dd 0 

section .text
insert_to_bin:
    push ebp
    mov ebp, esp

    mov esi, [ebp + 8] ; the chunk to insert
    mov eax, [free_list_head] ; head

    mov [esi], eax ; chunk->next = free list head

    push eax
    mov eax, 0
    mov [esi + 4], eax  ; chunk->prev = null
    pop eax

    cmp eax, 0 ; if free_list_head != null
    je skip_update_prev

    mov [eax + 4], esi ; free_list_head->prev = chunk

    skip_update_prev:
        mov [free_list_head], esi

    pop ebp

    ret


remove_from_bin:
    push ebp
    mov ebp, esp

    mov esi, [ebp + 8] ; esi = chunk

    

    mov eax, [esi]        ; eax = next chunk
    mov edx, [esi + 4]    ; edx = prev chunk


    cmp edx, 0
    je update_head

    mov [edx], eax
    jmp set_prev_of_next

    update_head:
    mov [free_list_head], eax

    set_prev_of_next:
        cmp eax, 0
        je done

    mov [eax + 4], edx

    done:
        pop ebp
        ret



find_fit:
    mov eax, 0
    ret
