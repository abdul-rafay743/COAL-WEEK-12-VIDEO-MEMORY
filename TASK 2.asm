.model small
.stack 100h

.data
msg db 'A',09h,'B',0Dh,0Ah,'C',0Dh,0Ah,'$',0
;           ^tab     ^CR  ^NL          

.code
main proc
    mov ax, @data
    mov ds, ax

    lea si, msg        
    call print_proc    ; print

    mov ah, 4Ch        
    int 21h
main endp
             
             
             
print_proc proc
next_char:
    mov al, [si]       
    inc si

    cmp al, '$'        
    je done

    cmp al, 0Ah        ; newline ?
    je do_lf

    cmp al, 0Dh        ; carriage return ?
    je do_cr

    cmp al, 09h        ; tab ?
    je do_tab

    ; normal character
    mov dl, al
    mov ah, 2
    int 21h
    jmp next_char

; newline (LF = 0Ah)
do_lf:
    mov dl, 0Ah
    mov ah, 2
    int 21h
    jmp next_char

; carriage return (CR = 0Dh)
do_cr:
    mov dl, 0Dh
    mov ah, 2
    int 21h
    jmp next_char

; tab = 8 spaces
do_tab:
    mov cx, 8
tab_loop:
    mov dl, ' '
    mov ah, 2
    int 21h
    loop tab_loop
    jmp next_char

done:
    ret
print_proc endp

end main