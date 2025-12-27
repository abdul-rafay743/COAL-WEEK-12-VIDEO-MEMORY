.model small
.stack 100h
.data
msg1 db "Hello World",0
msg2 db 12 dup(?)
.code

mov ax,@data
mov ds,ax
mov es,ax  

Mov si,offset msg1
Mov di,offset msg2
; moving offset of msg1 to SI
; moving offset of msg2 to DI

mov cx,11 ; initializing counter to iterate loop 11 times

copy:

movsb ; copying msg1 to msg2

loop copy

.exit