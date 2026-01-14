BITS 16
ORG 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov si, message

print:
    lodsb
    cmp al, 0
    je hang
    mov ah, 0x0E
    mov bh, 0x00
    mov bl, 0x07
    int 0x10
    jmp print

hang:
    hlt
    jmp hang

message db "Stage 1 bootloader is running!", 0

times 510 - ($ - $$) db 0
dw 0xAA55
