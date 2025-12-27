.model small
.stack 100h

.data
cursor   dw 0           ; linear cursor offset in video memory
cur_row  dw 0           ; 0..24
cur_col  dw 0           ; 0..79
attr     db 07h         ; white on black

msg1 db 'Hello World! This is a long line to test scrolling...',0

.code

;-----------------------------------------
; scroll_up: implements
; for(i=0;i<24;i++)
;   for(j=0;j<80;j++)
;     screen[i][j]=screen[i+1][j];
; for(j=0;j<80;j++)
;   screen[24][j]=' ';
;-----------------------------------------
scroll_up proc
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax,0B800h
    mov es,ax           ; video segment

    ; copy rows 1..24 to rows 0..23
    mov cx,24           ; i=0..23
    mov si,80*2         ; src start: row 1
    mov di,0            ; dst start: row 0
copy_rows:
    mov bx,80           ; j=0..79
copy_cols:
    mov ax,es:[si]      ; read from row i+1
    mov es:[di],ax      ; write into row i
    add si,2
    add di,2
    dec bx
    jnz copy_cols
    loop copy_rows

    ; clear last row (row 24) with spaces
    mov bx,80
    mov di,24*80*2      ; offset of row 24
clear_last:
    mov al,' '
    mov ah,attr
    mov es:[di],ax
    add di,2
    dec bx
    jnz clear_last

    ; after scroll, cursor at row 24, same column 0
    mov cur_row,24
    mov cur_col,0
    mov cursor,24*80*2  ; offset of row 24, col 0

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
scroll_up endp

;-----------------------------------------
; print: like your Task-1 but with row/col
;-----------------------------------------
print proc
    push bp
    mov  bp,sp
    push ds
    push es
    push si
    push di
    push ax
    push bx
    push cx
    push dx

    mov ax,@data
    mov ds,ax
    mov ax,0B800h
    mov es,ax

    mov si,[bp+4]        ; string address
    mov di,cursor        ; video offset
    mov ah,attr

print_loop:
    lodsb                ; AL = char
    cmp al,0
    je  print_done

    ; write char+attr at [ES:DI]
    stosw

    ; update col/row
    inc cur_col
    cmp cur_col,80
    jl  print_loop       ; still in same row

    ; wrap to next row
    mov cur_col,0
    inc cur_row
    add cursor,(80*2 - 80*2) ; cursor already moved by stosw
    ; recompute cursor = (row*80 + col)*2
    mov ax,cur_row
    mov bx,80
    mul bx               ; AX = row*80
    add ax,cur_col       ; + col
    shl ax,1             ; *2 bytes per cell
    mov cursor,ax
    mov di,ax

    ; if row == 25, scroll
    cmp cur_row,25
    jl  print_loop

    ; do scroll and continue printing on last row
    call scroll_up
    mov di,cursor
    jmp print_loop

print_done:
    ; save final cursor (already kept in 'cursor')
    pop dx
    pop cx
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
    mov ax,@data
    mov ds,ax

    ; print long text many times to see scroll
    mov cx,30
again:
    push offset msg1
    call print
    loop again

    mov ax,4C00h
    int 21h
end main
