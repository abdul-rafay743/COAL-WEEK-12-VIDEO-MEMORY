.model small
.stack 100h
.data
    cursor dw 0          ; Global cursor position (linear offset)
    attr db 07h          ; Default attribute (white on black)
msg1 db 'Hello World!', 0

.code
print proc
    push bp
    mov bp, sp
    push ds              
    push es
    push si
    push di
    push ax
    push bx
    
    mov ax, @data
    mov ds, ax           
    mov ax, 0B800h
    mov es, ax           ; ES- video memory
    
    mov si, [bp+4]       ; String parameter offset in DS
    mov di, cursor       ; Current cursor position
    mov ah, attr         ; Attribute byte
    
print_loop:
    lodsb                ; AL = [DS:SI]
    cmp al, 0            
    je print_done
    
    stosw                ; [ES:DI] = AX (AL=char, AH=attr)
    jmp print_loop
    
print_done:
    mov cursor, di       ; Update global cursor
    
    pop bx
    pop ax
    pop di
    pop si
    pop es
    pop ds
    pop bp
    ret 2                
print endp

main:
    mov ax, @data
    mov ds, ax
    
    ; Call print("Hello World!")
    push offset msg1
    call print
    
    mov ax, 4C00h
    int 21h
end main
