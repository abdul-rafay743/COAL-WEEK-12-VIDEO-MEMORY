.model small
.stack 100h
.data
msg db "Hello World",0
.code

mov ax,@data
mov ds,ax

Mov ax,0xB800
Mov es,ax

Mov di,0
mov bx,offset msg
mov si,0

display:
mov al, [bx+si]
; mov one character from array to al
cmp al,0
; compare is that character is null
je end ; if null, terminate loop
mov es:[di],al
; Otherwise, mov that character to video memory

add di,2
; add 2 to di, skipping the attribute part
inc si
; inc si to access the next character of array
jmp display ; iterate loop  

end:
.exit 
