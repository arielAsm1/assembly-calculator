[BITS 32]

global alignment

section .text
alignment:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8] 

    mov ecx, 8
    mov edx, 0       
    mov ebx, eax       
    div ecx

    cmp edx, 0
    je done

    sub ecx, edx
    add ebx, ecx

done:
    mov eax, ebx

    pop ebp
    
    ret
