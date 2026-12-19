[bits 16]
[org 0x7c00]
start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    sti
    mov si, boot_msg
    call print_string
    call load_stage2
    jmp 0x1000:0x0000
print_string:
    lodsb
    test al, al
    jz .done
    mov ah, 0x0e
    int 0x10
    jmp print_string
.done:
    ret
boot_msg db "bootkit: loading stage2...", 13, 10, 0
times 510 - ($ - $$) db 0
dw 0xaa55
