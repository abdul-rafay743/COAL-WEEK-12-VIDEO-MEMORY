.model small
.stack 100h
.data
.code

Mov ax,0xb800
Mov es,ax
Mov si,2000

Mov es:[si], 'H'
add si,2

Mov es:[si], 'E'
add si,2

Mov es:[si], 'L'
add si,2

Mov es:[si], 'L'
add si,2

Mov es:[si], 'O'

.exit 