section .data
    msg db "hexforge: assembling target...", 10
    msg_len equ $ - msg
section .text
    global _start
_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall
    call encode_instructions
    mov rax, 60
    xor rdi, rdi
    syscall
encode_instructions:
    push rbp
    mov rbp, rsp
    xor rcx, rcx
.loop:
    cmp rcx, 256
    jge .done
    inc rcx
    jmp .loop
.done:
    pop rbp
    ret
