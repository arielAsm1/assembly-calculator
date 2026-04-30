[BITS 32]

global dequeue
section .text

dequeue:
    push ebp
    mov  ebp, esp
    sub  esp, 4            ; reserve local for temp pointer

    push esi
    push ebx
    push edx
    push ecx

    mov  esi, [ebp + 8]       ; esi = pointer to queue struct
    mov  eax, [esi + 16]      ; eax = q->size
    cmp  eax, 0
    je   empty_queue

    ; load front index and data pointer
    mov  ecx, [esi + 4]       ; front index
    mov  ebx, [esi]           ; data pointer (char**)

    mov  edx, [ebx + ecx*4]   ; edx = dequeued string pointer

    ; save dequeued pointer to local
    mov  [ebp - 4], edx

    ; inc front and wrap with % capacity
    inc  ecx
    xor  edx, edx
    mov  eax, ecx
    mov  ebx, [esi + 12]      ; capacity
    cmp  ebx, 0
    je   zero_capacity

    div  ebx
    mov  [esi + 4], edx       ; q->front = remainder
    jmp  after_front_update

zero_capacity:
    mov  dword [esi + 4], 0

after_front_update:
    ; decrement size
    mov  eax, [esi + 16]
    dec  eax
    mov  [esi + 16], eax

    ; restore dequeued pointer to eax for return
    mov  eax, [ebp - 4]

    pop  ecx
    pop  edx
    pop  ebx
    pop  esi

    mov  esp, ebp
    pop  ebp
    ret

empty_queue:
    xor  eax, eax             ; return 0 if queue empty

    pop  ecx
    pop  edx
    pop  ebx
    pop  esi

    mov  esp, ebp
    pop  ebp
    ret
