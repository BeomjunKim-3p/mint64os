[BITS 64]
SECTION .text
global memset

; void *memset(void *dest, int c, size_t n)
; rdi = dest, esi = c, rdx = n
memset:
    push rbp
    mov rbp, rsp
    mov rax, rdi        ; return value = dest
    mov cl, sil         ; c
    test rdx, rdx
    jz .done
.loop:
    mov [rdi], cl
    inc rdi
    dec rdx
    jnz .loop
.done:
    pop rbp
    ret