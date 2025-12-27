.model small
.stack 100h
.data
msg db "Hello World"
len equ $- msg
.code 

mov ax,@data
mov ds,ax 

mov cx,len  

Mov ax,0xB800
Mov es,ax   

Mov di,0
LEA BX, msg
; LEA stands for Load Effective Address
; same effect like this instruction (mov bx,offset msg)


mov si,0 

display:
mov al, [bx+si]
; mov one character from array to al

mov es:[di],al
; mov that character to video memory   

add di,2
; add 2 to di, skipping the attribute part

inc si
; inc si to access the next character of array

loop display ; iterate loop

end:
.exit