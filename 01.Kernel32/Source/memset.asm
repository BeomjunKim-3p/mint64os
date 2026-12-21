[BITS 32]
SECTION .text
global memset

; void *memset(void *dest, int c, size_t n)
; i386 cdecl: [esp+4]=dest, [esp+8]=c, [esp+12]=n
memset:
    push ebp
    mov ebp, esp
    push edi
    mov edi, [ebp+8]        ; dest
    mov al, [ebp+12]        ; c (low byte)
    mov ecx, [ebp+16]       ; n
    mov edx, [ebp+8]        ; save dest for return
    test ecx, ecx
    jz .done
    rep stosb
.done:
    mov eax, edx
    pop edi
    pop ebp
    ret