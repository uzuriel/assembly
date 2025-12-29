.model small
.stack 0100h
.data
        msg1 db "NUMBER CONVERSION$"
	  msg2 db "[1] BINARY [2] OCTAL [3] DECIMAL [4] HEXADECIMAL$"
        msg3 db "INPUT CHOICE: $"
        msg4a db "INPUT A NUMBER [0000 - 1111]: $"
        msg4b db "INPUT A NUMBER [0 - 7]: $"
        msg4c db "INPUT A NUMBER [0 - 9]: $"
        msg4d db "INPUT A NUMBER [0 - F]: $"
        msg5 db "CONVERTED VALUE: $"
        msg6 db "INPUT ANOTHER [Y/N]: $"
        er db "ERROR: INVALID INPUT!$"
        num dw 0
        tmp dw 0
        chc1 db 0
	  chc2 db 0
        mlt dw 0
        ten dw 10
        b1a db 0
	  b1b db 0
	  b1c db 0
        b2a db 0
        lmt db 0
        
.code
start:
        mov ax, @data
        mov ds, ax
        
        mov ax, 0600h
        mov bh, 07h
        mov cx, 0000h
        mov dx, 184fh
        int 10h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0720h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg1
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0910h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg2
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0b21h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg3
        int 21h
        
        mov ah, 01h
        int 21h
        mov chc1, al
        cmp chc1, 31h
        je bin
        cmp chc1, 32h
        je oct
	  cmp chc1, 33h
	  je decim
	  cmp chc1, 34h
	  je hex
        jmp err0r

oct:    jmp octa

decim:  jmp deci

hex:    jmp hexa

bin:

        mov ah, 02h
        mov bh, 00h
        mov dx, 0d10h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg2
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0f21h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg3
        int 21h
        
        mov ah, 01h
        int 21h
        mov chc2, al
        cmp chc2, 32h
        je b2to8
	  cmp chc2, 33h
	  je b2to10
	  cmp chc2, 34h
	  je b2to16
        jmp err0r

b2to8:   jmp _2to8

b2to10:  jmp _2to10

b2to16:  jmp _2to16

octa:

        mov ah, 02h
        mov bh, 00h
        mov dx, 0d10h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg2
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0f21h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg3
        int 21h
        
        mov ah, 01h
        int 21h
        mov chc2, al
        cmp chc2, 31h
        je b8to2
	  cmp chc2, 33h
	  je b8to10
	  cmp chc2, 34h
	  je b8to16
        jmp err0r
 
b8to2:  jmp _8to2
b8to10: jmp _8to10
b8to16: jmp _8to16

deci:

        mov ah, 02h
        mov bh, 00h
        mov dx, 0d10h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg2
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0f21h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg3
        int 21h
        
        mov ah, 01h
        int 21h
        mov chc2, al
        cmp chc2, 31h
        je b10to2
	  cmp chc2, 32h
	  je b10to8
	  cmp chc2, 34h
	  je b10to16
        jmp err0r

b10to2: jmp _10to2
b10to8: jmp _10to8
b10to16:jmp _10to16

hexa:

        mov ah, 02h
        mov bh, 00h
        mov dx, 0d10h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg2
        int 21h
        
        mov ah, 02h
        mov bh, 00h
        mov dx, 0f21h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg3
        int 21h
      
        mov ah, 01h
        int 21h
        mov chc2, al
        cmp chc2, 31h
        je b16to2
	  cmp chc2, 32h
	  je b16to8
	  cmp chc2, 33h
	  je b16to10
        jmp err0r

b16to2: jmp _16to2
b16to8: jmp _16to8
b16to10:jmp _16to10
   
_2to8: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4a
        int 21h
        
        mov b1a, 2
        mov b1b, 4
	  mov b1c, 8
        mov b2a, 8
        mov lmt, 31h
        
        jmp cnvb

_2to10: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4a
        int 21h
        
        mov b1a, 2
        mov b1b, 4
	  mov b1c, 8
        mov b2a, 10
        mov lmt, 31h
        
        jmp cnvb

_2to16: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4a
        int 21h
        
        mov b1a, 2
        mov b1b, 4
	  mov b1c, 8
        mov b2a, 16
        mov lmt, 31h
        
        jmp cnvb

_8to2: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4b
        int 21h
        
        mov b1a, 8
        mov b2a, 2
        mov lmt, 37h
        
        jmp cnva
     
_8to10:         
	  mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4b
        int 21h
        
        mov b1a, 8
        mov b2a, 10
        mov lmt, 37h
        
        jmp cnva

_8to16: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4b
        int 21h
        
        mov b1a, 8
        mov b2a, 16
        mov lmt, 37h
        
        jmp cnva

_10to2: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4c
        int 21h
        
        mov b1a, 10
        mov b2a, 2
        mov lmt, 39h
        
        jmp cnva

_10to8: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4c
        int 21h
        
        mov b1a, 10
        mov b2a, 8
        mov lmt, 39h
        
        jmp cnva

_10to16: 
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4c
        int 21h
        
        mov b1a, 10
        mov b2a, 16
        mov lmt, 39h
        
        jmp cnva

_16to2:
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4d
        int 21h
        
        mov b1a, 16
        mov b2a, 2
        mov lmt, 39h
        
        jmp cnvc
        
_16to8:
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4d
        int 21h
        
        mov b1a, 16
        mov b2a, 8
        mov lmt, 39h
        
        jmp cnvc

_16to10:
        mov ah, 02h
        mov bh, 00h
        mov dx, 1117h
        int 10h
       
        mov ah, 09h
        mov dx, offset msg4d
        int 21h
        
        mov b1a, 16
        mov b2a, 10
        mov lmt, 39h
        
        jmp cnvc
        
ask:
        mov ah, 01h
        int 21h
        cmp al, 59h
        je st4rt
        cmp al, 79h
        je st4rt
        jmp exit

        
st4rt:  jmp start        
        
ques:        
        mov ah, 02h
        mov bh, 00h
        mov dx, 151dh
        int 10h
        
        mov ah, 09h
        mov dx, offset msg6
        int 21h
        
        jmp ask
        
err0r:
        mov ah, 02h
        mov bh, 00h
        mov dx, 131eh
        int 10h
        
        mov ah, 09h
        mov dx, offset er
        int 21h
        
        jmp ques

error1: jmp err0r
     
cnva:
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error1
        cmp al, lmt
        jg error1
        sub al, 30h
        jmp prnt1

cnvb:
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error1
        cmp al, lmt
        jg error1
        sub al, 30h
        jmp thous

thous:
        mul b1c
        mov bx, ax
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error1
        cmp al, lmt
        jg error1
        sub al, 30h
        jmp hund

hund:
        mul b1b
        add bx, ax
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error
        cmp al, lmt
        jg error1
        sub al, 30h
        jmp tens

tens:
        mul b1a
        add bx, ax
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error1
        cmp al, lmt
        jg error1
        sub al, 30h
        jmp ones

ones:

        mov ah, 00h
        add bx, ax
        mov num, bx
   
	  jmp prnt2
cnvc:
        mov ah, 01h
        int 21h
        cmp al, 30h
        jl error
        cmp al, lmt
        jg ltr1a
        sub al, 30h
        jmp prnt1

ltr1a:
        cmp al, 41h
        jl error
        cmp al, 46h
        jg ltr1b
        sub al, 37h
        jmp prnt1
ltr1b:  
        cmp al, 61h
        jl error
        cmp al, 66h
        jg error
        sub al, 57h
        jmp prnt1
        
error:  jmp err0r  
          
prnt1:        
        
        mov ah, 00h
        mov bx, ax
        mov num, bx
   
prnt2:
	  mov ah, 02h
        mov bh, 00h
        mov dx, 1317h
        int 10h
        
        mov ah, 09h
        mov dx, offset msg5
        int 21h
        
        mov cx, 0
        mov mlt, 1
        mov tmp, 0
        mov ax, num
        cmp chc2, 31h
        je lp1
    
cnv2:
        div b2a
        cmp ah, 9
        jg gtr1
        add ax, 3030h
        mov bh, al
        mov bl, ah
        
        jmp prt1
        
gtr1:    
        mov bh, al
        mov bl, ah
        mov al, bl
        mov ah, 00h
        mov cl, 10
        div cl
        mov bl, ah
        add bx, 3041h

prt1:        
        mov ah, 02h
        mov dl, bh
        int 21h
        mov dl, bl
        int 21h
        
        jmp ques   

lp1:    
        div b2a    
        add cx, 1
        mov bx, ax
        mov ah, 00h
        mov al, bh
        mul mlt
        add tmp, ax
        mov ax, mlt
        mul ten
        mov mlt, ax
        mov ah, 00h
        mov al, bl
        cmp al, b2a
        jge lp1
        add cx, 1
        mul mlt
        add tmp, ax
        
        mov ax, tmp
lp2:        
        div mlt
        mov tmp, dx
        add al, 30h
        mov ah, 02h
        mov dl, al
        int 21h
        mov ax, tmp
        mul ten
        mov tmp, ax
        loop lp2
        jmp ques
        
exit:
        mov ax, 4c00h
        int 21h

end start
