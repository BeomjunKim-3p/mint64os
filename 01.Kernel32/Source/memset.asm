[BITS 32]
SECTION .text
global memset

; void *memset(void *dest, int c, size_t n)
; i386 cdecl: [esp+4]=dest, [esp+8]=c, [esp+12]=n
memset:
    push ebp
    mov ebp, esp
    push edi
    mov edi, [ebp+4]        ; dest
    mov al, [ebp+8]         ; c (low byte)
    mov ecx, [ebp+12]       ; n
    mov edx, [ebp+4]        ; save dest for return
    test ecx, ecx
    jz .done
    rep stosb
.done:
    mov eax, edx
    pop edi
    pop ebp
    ret