.model small
.stack 0100h
.data

frontp1 db "ASSEMBLY LANGUAGE PROJECT$"
frontp2 db "(CALCULATOR AND NUMBER SYSTEM CONVERSION)$"
title1 db "GROUP 2 (BSCS 2-2)$"
title2 db "MEMBERS:$"
memb1 db "BAROT, CARL MATTHEW B.$"
memb2 db "BENAVIDES, SEAN LESTER C.$"
memb3 db "BORBON, MARY JANELLY S.$"
memb4 db "DACOCO, FRENZO ARCHIEL$"
memb5 db "OBISPO, PAULINE REGINA J.$"
memb6 db "PARUNGAO, CEDRIC ATHELSTAN M.$"
memb7 db "PETRAS, MARK CRISTOPHER B.$"
memb8 db "REMIENDO, RIANNE GAYLE N.$"
memb9 db "SALANGSANG, GIDEON ANTONY B.$"
memb10 db "VELASCO, IANNAH CAYLE S.$"
title3 db "PRESS ANY KEY TO CONTINUE...$"

front1 db "MAIN MENU$"
front2 db "[1] CALCULATOR$"
front3 db "[2] NUMBER SYSTEM CONVERSION$"
front4 db "INPUT CHOICE: $"
mm db "JUMP TO MAIN MENU [Y/N]: $"

cmsg1 db "CALCULATOR$"
cmsg2 db "[1] ADDITION [2] SUBTRACTION [3] MULTIPLICATION [4] DIVISION$"
cmsg3 db "INPUT OPERATION: $"
cmsg4 db "[1] BINARY [2] OCTAL [3] DECIMAL [4] HEXADECIMAL$"
cmsg5 db "CHOOSE BASE: $"
cmsg6a db "INPUT FIRST NUMBER [0000 - 1111]: $"
cmsg6b db "INPUT FIRST NUMBER [0 - 7]: $"
cmsg6c db "INPUT FIRST NUMBER [0 - 9]: $"
cmsg6d db "INPUT FIRST NUMBER [0 - F]: $"
cmsg7a db "INPUT SECOND NUMBER [0000 - 1111]: $"
cmsg7b db "INPUT SECOND NUMBER [0 - 7]: $"
cmsg7c db "INPUT SECOND NUMBER [0 - 9]: $"
cmsg7d db "INPUT SECOND NUMBER [0 - F]: $"
cmsg8 db 0Ah, 0Ah, "                                THE RESULT IS: $"
cmsg9 db, 0Ah, 0Ah, "                             THE RESULT IS: $"
negative db "-$"
cmsg10 db 0Ah, "                             THE REMAINDER IS: $"

nmsg1 db "NUMBER SYSTEM CONVERSION$"
nmsg2 db "[1] BINARY [2] OCTAL [3] DECIMAL [4] HEXADECIMAL$"
nmsg3a db "FROM BASE: $"
nmsg3b db "CONVERT TO BASE: $"
nmsg4a db "INPUT A NUMBER [0000 - 1111]: $"
nmsg4b db "INPUT A NUMBER [0 - 7]: $"
nmsg4c db "INPUT A NUMBER [0 - 9]: $"
nmsg4d db "INPUT A NUMBER [0 - F]: $"
nmsg5 db "CONVERTED VALUE: $"
anot db "INPUT ANOTHER [Y/N]: $"
er db 0Ah, 0Ah, 0Ah, "                              ERROR: INVALID INPUT!$"
num dw 0
num1 db 0
num2 db 0
result db 0
result1 dw 0 
tmp dw 0
chc db 0
chc1 db 0
chc2 db 0
chc3 db 0
mlt dw 0
ten dw 10
b1a db 0
b1b db 0
b1c db 0
b2a db 0
lmt db 0
ct db 0
loopt db 0
result_octal db 0, 0
buffer DB 6
output DB 6 DUP(?)
remainder db 0
.code

main proc
 mov ax, @data
 mov ds, ax
 call cls
 mov dx, 0B1Ch
 call setcur
 mov dx, offset frontp1
 call outstr
 mov dx, 0C14h
 call setcur
 mov dx, offset frontp2
 call outstr

 mov ah, 08h
 int 21h
 call cls

 mov dx, 041Fh
 call setcur
 mov dx, offset title1
 call outstr
 
 mov dx, 0624h
 call setcur
 mov dx, offset title2
 call outstr
 
 mov dx, 081Dh
 call setcur
 mov dx, offset memb1
 call outstr
 
 mov dx, 091Ch
 call setcur
 mov dx, offset memb2
 call outstr

 mov dx, 0A1Dh
 call setcur
 mov dx, offset memb3
 call outstr

 mov dx, 0B1Dh
 call setcur
 mov dx, offset memb4
 call outstr

 mov dx, 0C1Ch
 call setcur
 mov dx, offset memb5
 call outstr

 mov dx, 0D1Ah
 call setcur
 mov dx, offset memb6
 call outstr

 mov dx, 0E1Bh
 call setcur
 mov dx, offset memb7
 call outstr

 mov dx, 0F1Ch
 call setcur
 mov dx, offset memb8
 call outstr

 mov dx, 101Ah
 call setcur
 mov dx, offset memb9
 call outstr

 mov dx, 111Ch
 call setcur
 mov dx, offset memb10
 call outstr

 mov dx, 141Ah
 call setcur
 mov dx, offset title3
 call outstr

 mov ah, 08h
 int 21h

start:
 call cls

 mov dx, 0924h
 call setcur
 mov dx, offset front1
 call outstr

 mov dx, 0B1Ah
 call setcur
 mov dx, offset front2
 call outstr

 mov dx, 0C1Ah
 call setcur
 mov dx, offset front3
 call outstr

 mov dx, 0F21h
 call setcur
 mov dx, offset front4
 call outstr

 call choice
 mov chc, al
 cmp chc, 31h
 je calc
 cmp chc, 32h
 je numc
 jmp err0r

calc:
 call calcu

numc: 
 call numcon

ask:
 mov ah, 01h
 int 21h
 cmp al, 59h
 je st4rt
 cmp al, 79h
 je st4rt
 jmp exit
        
st4rt:  
 jmp start        
        
ques:  
 mov dx, 141Dh
 call setcur
 mov dx, offset anot
 call outstr
        
 jmp ask
        
err0r:
 mov dx, offset er
 call outstr
        
 jmp ques

exit:
 mov dx, 161Bh
 call setcur
 mov dx, offset mm
 call outstr
 call choice
 cmp al, 59h
 je st4rt
 cmp al, 79h
 je st4rt
 mov ax, 4C00h
 int 21h

main endp

calcu proc
cstart:
 mov ax, @data
 mov ds, ax                                                                
 call cls
 
 mov dx, 0323h
 call setcur

 mov dx, offset cmsg1
 call outstr

 mov dx, 050Ah
 call setcur

 mov dx, offset cmsg2
 call outstr

 mov dx, 071Fh
 call setcur

 mov dx, offset cmsg3
 call outstr
 
 call choice
 mov chc1, al
 cmp chc1, 31h
 je add1
 cmp chc1, 32h
 je sub1
 cmp chc1, 33h
 je mul1
 cmp chc1, 34h
 je div1
 jmp cerror1

add1: jmp add2
sub1: jmp sub2
mul1: jmp mul2
div1: jmp div2

add2:
 mov dx, 0910h
 call setcur

 mov dx, offset cmsg4
 call outstr

 mov dx, 0B21h
 call setcur

 mov dx, offset cmsg5
 call outstr

 call choice
 mov chc2, al
 cmp chc2, 31h
 je adbi1
 cmp chc2, 32h
 je adoc1
 cmp chc2, 33h
 je adde1
 cmp chc2, 34h
 je adhe1
 jmp cerror1
 
adbi1: jmp addbin
adoc1: jmp addoct
adde1: jmp adddec
adhe1: jmp addhex

sub2:
 mov dx, 0910h
 call setcur

 mov dx, offset cmsg4
 call outstr

 mov dx, 0B21h
 call setcur

 mov dx, offset cmsg5
 call outstr

 call choice
 mov chc2, al
 cmp chc2, 31h
 je subi1
 cmp chc2, 32h
 je suoc1
 cmp chc2, 33h
 je sude1
 cmp chc2, 34h
 je suhe1
 jmp cerror1

subi1: jmp subbin
suoc1: jmp suboct
sude1: jmp subdec
suhe1: jmp subhex

mul2:
 mov dx, 0910h
 call setcur

 mov dx, offset cmsg4
 call outstr

 mov dx, 0B21h
 call setcur

 mov dx, offset cmsg5
 call outstr

 call choice
 mov chc2, al
 cmp chc2, 31h
 je mubi1
 cmp chc2, 32h
 je muoc1
 cmp chc2, 33h
 je mude1
 cmp chc2, 34h
 je muhe1
 jmp cerror1

mubi1: jmp mulbin
muoc1: jmp muloct
mude1: jmp muldec
muhe1: jmp mulhex

div2:
 mov dx, 0910h
 call setcur

 mov dx, offset cmsg4
 call outstr

 mov dx, 0B21h
 call setcur

 mov dx, offset cmsg5
 call outstr

 call choice
 mov chc2, al
 cmp chc2, 31h
 je dibi1
 cmp chc2, 32h
 je dioc1
 cmp chc2, 33h
 je dide1
 cmp chc2, 34h
 je dihe1
 jmp cerror1

dibi1: jmp divbin
dioc1: jmp divoct
dide1: jmp divdec
dihe1: jmp divhex
cerror1: jmp cerr0r

addbin:
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov dx, 0D15h
 call setcur
 mov dx, offset cmsg6a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror1
 cmp al, 31h
 jg cerror1
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror1
 cmp al, 31h
 jg cerror1
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror1
 cmp al, 31h
 jg cerror1
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror1
 cmp al, 31h
 jg cerror1
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num1, dl

 mov dx, 0F14h
 call setcur

 mov dx, offset cmsg7a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror11
 cmp al, 31h
 jg cerror11
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror11
 cmp al, 31h
 jg cerror11
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror11
 cmp al, 31h
 jg cerror11
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror11
 cmp al, 31h
 jg cerror11
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num2, dl
 jmp addbin2

cerror11: jmp cerr0r

addbin2:

 mov al, num1
 add al, num2
 xor ah, ah
 mov result, al
 mov ah, 00h
 mov cx, 4
 mov ct, 0
 lea di, output

convert_loopaddbin:
 xor dx, dx
 mov bx, 2
 div bx
 add dl, 30h
 mov [di], dl
 inc di
 dec cx
 inc ct
 test ax, ax
 jnz convert_loopaddbin

 mov ah, 09h
 mov dx, offset cmsg9
 int 21h
 mov dl, 30h
 call printchar
 call printchar
 call printchar

  mov ah, 02h
print_loopaddbin:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopaddbin

 jmp cques

cerror10: jmp cerr0r

addoct:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror10
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror10
 mov num2, al

 mov al, num1
 add al, num2
 cmp al, 7
 jbe addoct1

 add al, 30h
 sub al, 8
 mov result_octal + 1, al
 mov al, 49
 mov result_octal, al
 jmp addoct2

addoct1:
 add al, 30h
 mov result_octal + 1, al
 mov al, 48
 mov result_octal, al
 
addoct2:
 mov dx, offset cmsg8
 call outstr

 mov dl, result_octal
 call printchar
 mov dl, result_octal + 1
 call printchar
 
 jmp cques

adddec:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6c
 call outstr
 call choice
 cmp al, 30h
 jl cerror9
 cmp al, 39h
 jg cerror9
 mov bl, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7c
 call outstr
 call choice
 cmp al, 30h
 jl cerror9
 cmp al, 39h
 jg cerror9
 mov cl, al

 add al, bl
 mov ah, 0
 aaa

 mov bx, ax
 add bx, 3030h

 mov dx, offset cmsg8
 call outstr

 mov dl, bh
 call printchar

 mov dl, bl
 call printchar
 
 jmp cques

cerror9: jmp cerr0r

addhex:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror9
 cmp dl, 39H
 jg ltraddA1
 sub dl, 30H
 mov num1, dl
 jmp secdigadd

 ltraddA1:
  cmp dl, 41h
  jl cerror9
  cmp dl, 46H
  jg ltraddB1
  sub dl, 37h
  mov num1, dl
  jmp secdigadd

 ltraddB1:
  cmp dl, 61h
  jl cerror9
  cmp dl, 66h
  jg cerror9
  sub dl, 57h
  mov num1, dl
  jmp secdigadd

secdigadd:
 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror9
 cmp dl, 39H
 jg ltraddA2
 sub dl, 30H
 mov num2, dl
 jmp addhex2

 ltraddA2:
  cmp dl, 41h
  jl cerror9
  cmp dl, 46H
  jg ltraddB2
  sub dl, 37h
  mov num2, dl
  jmp addhex2

 ltraddB2:
  cmp dl, 61h
  jl cerror2
  cmp dl, 66h
  jg cerror2
  sub dl, 57h
  mov num2, dl
  jmp addhex2

addhex2:
 mov al, num1
 add al, num2
 xor ah, ah
 mov result, al
 mov ah, 00h
 mov cx, 4
 lea di, output

convert_loopaddhex:
 xor dx, dx
 mov bx, 16

 div bx
 cmp dl, 9
 jbe numaddhex
 ja lttraddhex

 numaddhex:
  add dl, 30h
  jmp nextdiv
 
 lttraddhex:
  add dl, 37h

 nextadd:
  mov [di], dl
  inc di
  dec cx
  test ax, ax
  jnz convert_loopaddhex

 mov dx, offset cmsg8
 call outstr
 mov ah, 02h
 mov dx, offset output

 print_loopaddhex:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopaddhex
  jmp cques

cerror2: jmp cerr0r

subbin:
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov dx, 0D15h
 call setcur
 mov dx, offset cmsg6a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror2
 cmp al, 31h
 jg cerror2
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror2
 cmp al, 31h
 jg cerror2
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror2
 cmp al, 31h
 jg cerror2
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror13
 cmp al, 31h
 jg cerror13
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num1, dl

 mov dx, 0F14h
 call setcur

 mov dx, offset cmsg7a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror13
 cmp al, 31h
 jg cerror13
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror13
 cmp al, 31h
 jg cerror13
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror13
 cmp al, 31h
 jg cerror13
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror13
 cmp al, 31h
 jg cerror13
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num2, dl
 jmp subbin2

cerror13: jmp cerr0r

subbin2:
 mov al, num1
 sub al, num2
 xor ah, ah
 mov result, al
 mov ah, 00h
 mov cx, 4
 lea di, output
 cmp result, 0
 jge subbin3
 mov al, num2
 sub al, num1
 xor ah, ah

subbin3:
 xor dx, dx
 mov bx, 2
 div bx
 add dl, 30h
 mov [di], dl
 inc di
 dec cx
 inc ct
 test ax, ax
 jnz subbin3
 mov dx, offset cmsg9
 call outstr
 cmp result, 0
 jge subbin4
 mov dx, offset negative
 call outstr

subbin4:
 mov dl, 30h
 call printchar
 call printchar
 call printchar
 mov ah, 02h

subbin5:
 dec di
 mov dl, [di]
 int 21h
 cmp di, offset output
 jne subbin5
 jmp cques

cerror14: jmp cerr0r

suboct:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror14
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror14
 mov num2, al

 mov al, num1
 sub al, num2
 cmp al, 0
 mov result, al
 jge suboct1

 mov al, num2
 sub al, num1

suboct1:
 add al, 30h
 mov result_octal + 1, al
 mov al, 48
 mov result_octal, al

suboct2:
 mov dx, offset cmsg8
 call outstr
 cmp result, 0
 jge suboct3
 mov dx, offset negative
 call outstr

suboct3:
 mov dl, result_octal
 call printchar
 mov dl, result_octal + 1
 call printchar
 

 jmp cques

subdec:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6c
 call outstr
 call choice
 cmp al, 30h
 jl cerror8
 cmp al, 39h
 jg cerror8
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7c
 call outstr
 call choice
 cmp al, 30h
 jl cerror8
 cmp al, 39h
 jg cerror8
 mov num2, al

 mov al, num1
 sub al, num2
 cmp al, 0
 mov result, al
 jge subdec2
 mov al, num2
 sub al, num1
 
subdec2:
 add al, 48

 mov dx, offset cmsg8
 call outstr
 cmp result, 0
 jge subdec3
 mov dx, offset negative
 call outstr

subdec3:
 mov dl, al
 call printchar

 jmp cques

cerror8: jmp cerr0r

subhex:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror8
 cmp dl, 39H
 jg ltrsubA1
 sub dl, 30H
 mov num1, dl
 jmp secdigsub

 ltrsubA1:
  cmp dl, 41h
  jl cerror8
  cmp dl, 46H
  jg ltrsubB1
  sub dl, 37h
  mov num1, dl
  jmp secdigsub

 ltrsubB1:
  cmp dl, 61h
  jl cerror8
  cmp dl, 66h
  jg cerror8
  sub dl, 57h
  mov num1, dl
  jmp secdigsub

secdigsub:
 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror8
 cmp dl, 39H
 jg ltrsubA2
 sub dl, 30H
 mov num2, dl
 jmp subhex2

 ltrsubA2:
  cmp dl, 41h
  jl cerror8
  cmp dl, 46H
  jg ltrsubB2
  sub dl, 37h
  mov num2, dl
  jmp subhex2

 ltrsubB2:
  cmp dl, 61h
  jl cerror3
  cmp dl, 66h
  jg cerror3
  sub dl, 57h
  mov num2, dl
  jmp subhex2

 subhex2:
  mov al, num1
  sub al, num2
  cmp al, 0
  jge subhex3

  mov dx, offset cmsg8
  call outstr
  mov dx, offset negative
  call outstr
  neg al
  add al, 30h
  jmp subhex4

 subhex3:
  add al, 30h
  mov dx, offset cmsg8
  call outstr
 subhex4:
  mov ah, 00h
  mov bl, al
  and bl, 0Fh
  cmp bl, 9
  jbe subhex5
  add bl, 'A' - 10
  jmp subhex6
 
 subhex5:
  add bl, '0'
 subhex6:
  mov dl, bl
  call printchar

 jmp cques

cerror3: jmp cerr0r

mulbin:
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov dx, 0D15h
 call setcur
 mov dx, offset cmsg6a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror3
 cmp al, 31h
 jg cerror3
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror3
 cmp al, 31h
 jg cerror3
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror3
 cmp al, 31h
 jg cerror3
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror3
 cmp al, 31h
 jg cerror3
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num1, dl

 mov dx, 0F14h
 call setcur

 mov dx, offset cmsg7a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror15
 cmp al, 31h
 jg cerror15
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror15
 cmp al, 31h
 jg cerror15
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror15
 cmp al, 31h
 jg cerror15
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror15
 cmp al, 31h
 jg cerror15
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num2, dl
 jmp mulbin2

cerror15: jmp cerr0r

mulbin2:

 mov al, num1
 mov bl, num2
 xor ah, ah
 mul bl
 mov result, al
 mov ah, 00h
 mov cx, 8 
 lea di, output

convert_loopmulbin:
 xor dx, dx
 mov bx, 2
 div bx
 add dl, 30h
 mov [di], dl
 inc di
 dec cx
 test ax, ax
 jnz convert_loopmulbin

 mov dx, offset cmsg9
 call outstr
 mov dl, 30h
 call printchar
 call printchar
 call printchar
 mov ah, 02h

 print_loopmulbin:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopmulbin
 jmp cques

cerror16: jmp cerr0r

muloct:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror16
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror16
 mov num2, al

 mov al, num1
 mov bl, num2
 xor ah, ah
 mul bl

 mov dl, al
 shr al, 3
 add al, 30h
 mov result_octal + 1, al
 and dl, 07h
 add dl, 30h
 mov result_octal, dl
 
 mov dx, offset cmsg8
 call outstr
 mov dl, result_octal + 1
 call printchar
 mov dl, result_octal
 call printchar

 jmp cques

muldec: 
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6c
 call outstr
 call choice
 cmp al, 30h
 jl cerror5
 cmp al, 39h
 jg cerror5
 sub al, 30h
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7c
 call outstr
 call choice
 cmp al, 30h
 jl cerror5
 cmp al, 39h
 jg cerror5
 sub al, 30h
 mov num2, al

 mul num1
 mov result, al
 aam

 add ax, 3030h
 mov bx, ax

 mov dx, offset cmsg8
 call outstr
 mov dl, bh
 call printchar
 mov dl, bl
 call printchar
 jmp cques

cerror5: jmp cerr0r

mulhex:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror5
 cmp dl, 39H
 jg ltrmulA1
 sub dl, 30H
 mov num1, dl
 jmp secdigmul

 ltrmulA1:
  cmp dl, 41h
  jl cerror5
  cmp dl, 46H
  jg ltrmulB1
  sub dl, 37h
  mov num1, dl
  jmp secdigmul

 ltrmulB1:
  cmp dl, 61h
  jl cerror5
  cmp dl, 66h
  jg cerror5
  sub dl, 57h
  mov num1, dl
  jmp secdigmul

secdigmul:
 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror5
 cmp dl, 39H
 jg ltrmulA2
 sub dl, 30H
 mov num2, dl
 jmp mulhex2

 ltrmulA2:
  cmp dl, 41h
  jl cerror5
  cmp dl, 46H
  jg ltrmulB2
  sub dl, 37h
  mov num2, dl
  jmp mulhex2

 ltrmulB2:
  cmp dl, 61h
  jl cerror4
  cmp dl, 66h
  jg cerror4
  sub dl, 57h
  mov num2, dl
  jmp mulhex2

mulhex2:
 mov al, num1
 mov bl, num2
 xor ah, ah
 mul bl
 mov result, al
 mov ah, 00h
 mov cx, 4
 lea di, output

convert_loopmulhex:
 xor dx, dx
 mov bx, 16

 div bx
 cmp dl, 9
 jbe nummulhex
 ja lttrmulhex

 nummulhex:
  add dl, 30h
  jmp nextmul
 
 lttrmulhex:
  add dl, 37h

 nextmul:
  mov [di], dl
  inc di
  dec cx
  test ax, ax
  jnz convert_loopmulhex

 mov dx, offset cmsg8
 call outstr
 mov ah, 02h
 mov dx, offset output

 print_loopmulhex:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopmulhex
  jmp cques
 
 jmp cques

cerror4: jmp cerr0r

divbin:
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov dx, 0D15h
 call setcur
 mov dx, offset cmsg6a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror4
 cmp al, 31h
 jg cerror4
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror4
 cmp al, 31h
 jg cerror4
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror4
 cmp al, 31h
 jg cerror4
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror4
 cmp al, 31h
 jg cerror4
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num1, dl

 mov dx, 0F14h
 call setcur

 mov dx, offset cmsg7a
 call outstr
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror17
 cmp al, 31h
 jg cerror17
 sub al, 30h

 mul b1c
 mov dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror17
 cmp al, 31h
 jg cerror17
 sub al, 30h

 mul b1b
 add dl, al
 call choice
 mov ah, 00h
 cmp al, 30h
 jl cerror17
 cmp al, 31h
 jg cerror17
 sub al, 30h

 mul b1a
 add dl, al
 call choice
 cmp al, 30h
 jl cerror17
 cmp al, 31h
 jg cerror17
 sub al, 30h

 mov ah, 00h
 add dl, al
 mov num2, dl
 jmp divbin2

cerror17: jmp cerr0r

divbin2:
 mov bl, num2
 mov al, num1
 xor ah, ah
 div bl
 mov result, al
 mov remainder, ah
 mov ah, 00h
 mov cx, 4
 lea di, output

convert_loopdivbin:
 xor dx, dx
 mov bx, 2
 div bx
 add dl, 30h
 mov [di], dl
 inc di
 dec cx
 test ax, ax
 jnz convert_loopdivbin

 mov ah, 02h
 mov dx, offset cmsg9
 call outstr
 mov dl, 30h
 call printchar
 call printchar
 call printchar
 mov ah, 02h

 print_loopdivbin:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopdivbin

 mov dx, offset cmsg10
 call outstr
 mov dl, 30h
 call printchar
 call printchar
 call printchar
 mov ah, 00h
 mov al, remainder
 xor cx, cx
 divbin_remloop:
  xor dx, dx
  mov bx, 2
  div bx
  add dl, '0'
  push dx
  inc cx
  test al, al
  jnz divbin_remloop
 mov ah, 02h
 prntbin_remloop:
  pop dx 
  int 21h
  dec cx
  jnz prntbin_remloop

 jmp cques

cerror20: jmp cerr0r

divoct:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror20
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7b
 call outstr
 call choice
 sub al, 30h
 cmp al, 7
 ja cerror20
 mov num2, al
 
 mov al, num1
 xor ah, ah
 div num2
 mov remainder, ah
 add al, 30h
 mov result_octal + 1, al
 mov al, 48
 mov result_octal, al

 mov dx, offset cmsg8
 call outstr
 mov dl, result_octal
 call printchar
 mov dl, result_octal + 1
 call printchar

 mov dx, offset cmsg10
 call outstr
 mov dl, remainder
 add dl, 30h
 call printchar
 
 jmp cques

divdec:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6c
 call outstr
 call choice
 cmp al, 30h
 jl cerror6
 cmp al, 39h
 jg cerror6
 sub al, 30h
 mov num1, al

 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7c
 call outstr
 call choice
 cmp al, 30h
 jl cerror6
 cmp al, 39h
 jg cerror6
 sub al, 30h
 mov num2, al

 mov cl, num1
 mov ch, 00
 mov ax, cx

 div num2
 mov result, al
 mov remainder, ah
 mov ah, 00
 aad

 add ax, 3030h
 mov bx, ax

 mov dx, offset cmsg8
 call outstr

 mov dl, bh
 call printchar
 mov dl, bl
 call printchar
 
 mov dx, offset cmsg10
 call outstr
 mov dl, remainder
 add dl, 30h
 call printchar
 

 jmp cques

cerror6: jmp cerr0r

divhex:
 mov dx, 0D1Ah
 call setcur
 mov dx, offset cmsg6d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror6
 cmp dl, 39H
 jg ltrdivA1
 sub dl, 30H
 mov num1, dl
 jmp secdigdiv

 ltrdivA1:
  cmp dl, 41h
  jl cerror6
  cmp dl, 46H
  jg ltrdivB1
  sub dl, 37h
  mov num1, dl
  jmp secdigdiv

 ltrdivB1:
  cmp dl, 61h
  jl cerror6
  cmp dl, 66h
  jg cerror6
  sub dl, 57h
  mov num1, dl
  jmp secdigdiv

secdigdiv:
 mov dx, 0F19h
 call setcur
 mov dx, offset cmsg7d
 call outstr
 call choice
 mov ah, 00h
 mov dl, al
 cmp dl, 30H
 jl cerror6
 cmp dl, 39H
 jg ltrdivA2
 sub dl, 30H
 mov num2, dl
 jmp divhex2

 ltrdivA2:
  cmp dl, 41h
  jl cerror6
  cmp dl, 46H
  jg ltrdivB2
  sub dl, 37h
  mov num2, dl
  jmp divhex2

 ltrdivB2:
  cmp dl, 61h
  jl cerror7
  cmp dl, 66h
  jg cerror7
  sub dl, 57h
  mov num2, dl
  jmp divhex2

divhex2:
 mov al, num1
 mov bl, num2
 xor ah, ah
 div bl
 mov result1, ax
 mov remainder, ah
 mov ah, 00h
 mov cx, 4
 lea di, output

convert_loopdivhex:
 xor dx, dx
 mov bx, 16

 div bx
 cmp dl, 9
 jbe numdivhex
 ja lttrdivhex

 numdivhex:
  add dl, 30h
  jmp nextdiv
 
 lttrdivhex:
  add dl, 37h

 nextdiv:
  mov [di], dl
  inc di
  dec cx
  test ax, ax
  jnz convert_loopdivhex

 mov dx, offset cmsg8
 call outstr
 mov ah, 02h
 mov dx, offset output

 print_loopdivhex:
  dec di
  mov dl, [di]
  int 21h
  cmp di, offset output
  jne print_loopdivhex
 
 mov dx, offset cmsg10
 call outstr
 mov dl, remainder
 cmp dl, 9
 ja ltrrem
 add dl, 30h
 jmp prntrem
 
 ltrrem:
  add dl, 37h
 
 prntrem:
 call printchar
  jmp cques

cerror7: jmp cerr0r

cask:
 mov ah, 01h
 int 21h
 cmp al, 59h
 je cst4rt
 cmp al, 79h
 je cst4rt
 jmp cexit
        
cst4rt:  
 jmp cstart        
        
cques: 
 mov dx, 141Dh
 call setcur 
 mov dx, offset anot
 call outstr
        
 jmp cask
        
cerr0r:
 mov dx, offset er
 call outstr
        
 jmp cques

cexit:
 jmp exit

calcu endp

numcon proc near
nstart:
 call cls
      
 mov dx, 071Ch
 call setcur       
 mov dx, offset nmsg1
 call outstr
 
 mov dx, 0910h
 call setcur       
 mov dx, offset nmsg2
 call outstr

 mov dx, 0B1Fh
 call setcur       
 mov dx, offset nmsg3a
 call outstr

 call choice
 mov chc1, al
 cmp chc1, 31h
 je b1
 cmp chc1, 32h
 je o1
 cmp chc1, 33h
 je d1
 cmp chc1, 34h
 je h1
 jmp nerr0r

b1: jmp bin
o1: jmp oct
d1: jmp deci
h1: jmp hex

bin:
 mov dx, 0D1Fh
 call setcur       
 mov dx, offset nmsg3b
 call outstr
        
 call choice
 mov chc2, al
 cmp chc2, 32h
 je b2to8
 cmp chc2, 33h
 je b2to10
 cmp chc2, 34h
 je b2to16
 jmp nerr0r

b2to8:  jmp _2to8
b2to10: jmp _2to10
b2to16: jmp _2to16

oct:
 mov dx, 0D1Fh
 call setcur       
 mov dx, offset nmsg3b
 call outstr
        
 call choice
 mov chc2, al
 cmp chc2, 31h
 je b8to2
 cmp chc2, 33h
 je b8to10
 cmp chc2, 34h
 je b8to16
 jmp nerr0r
 
b8to2:  jmp _8to2
b8to10: jmp _8to10
b8to16: jmp _8to16

deci:
 mov dx, 0D1Fh
 call setcur       
 mov dx, offset nmsg3b
 call outstr
        
 call choice
 mov chc2, al
 cmp chc2, 31h
 je b10to2
 cmp chc2, 32h
 je b10to8
 cmp chc2, 34h
 je b10to16
 jmp nerr0r

b10to2: jmp _10to2
b10to8: jmp _10to8
b10to16:jmp _10to16

hex:
 mov dx, 0D1Fh
 call setcur       
 mov dx, offset nmsg3b
 call outstr
        
 call choice
 mov chc2, al
 cmp chc2, 31h
 je b16to2
 cmp chc2, 32h
 je b16to8
 cmp chc2, 33h
 je b16to10
 jmp nerr0r

b16to2: jmp _16to2
b16to8: jmp _16to8
b16to10:jmp _16to10
   
_2to8: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4a
 call outstr
        
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov b2a, 8
 mov lmt, 31h
        
 jmp cnvb

_2to10: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4a
 call outstr
        
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov b2a, 10
 mov lmt, 31h
        
 jmp cnvb

_2to16: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4a
 call outstr
        
 mov b1a, 2
 mov b1b, 4
 mov b1c, 8
 mov b2a, 16
 mov lmt, 31h
        
 jmp cnvb

_8to2: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4b
 call outstr
        
 mov b1a, 8
 mov b2a, 2
 mov lmt, 37h
        
 jmp cnva
     
_8to10:         
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4b
 call outstr
        
 mov b1a, 8
 mov b2a, 10
 mov lmt, 37h
        
 jmp cnva

_8to16: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4b
 call outstr
        
 mov b1a, 8
 mov b2a, 16
 mov lmt, 37h
        
 jmp cnva

_10to2: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4c
 call outstr
        
 mov b1a, 10
 mov b2a, 2
 mov lmt, 39h
        
 jmp cnva

_10to8: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4c
 call outstr
        
 mov b1a, 10
 mov b2a, 8
 mov lmt, 39h
        
 jmp cnva

_10to16: 
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4c
 call outstr
        
 mov b1a, 10
 mov b2a, 16
 mov lmt, 39h
        
 jmp cnva

_16to2:
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4d
 call outstr
        
 mov b1a, 16
 mov b2a, 2
 mov lmt, 39h
        
 jmp cnvc
        
_16to8:
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4d
 call outstr
        
 mov b1a, 16
 mov b2a, 8
 mov lmt, 39h
        
 jmp cnvc

_16to10:
 mov dx, 0F17h
 call setcur
 mov dx, offset nmsg4d
 call outstr
        
 mov b1a, 16
 mov b2a, 10
 mov lmt, 39h
        
 jmp cnvc
        
nask:
 call choice
 cmp al, 59h
 je nst4rt
 cmp al, 79h
 je nst4rt
 jmp nexit
   
nst4rt: jmp nstart        
        
nques:
 mov dx, 141Dh
 call setcur        
 mov dx, offset anot
 call outstr
        
 jmp nask
        
nerr0r:
 mov dx, offset er
 call outstr
        
 jmp nques

nerror1: jmp nerr0r
     
cnva:
 call choice
 cmp al, 30h
 jl nerror1
 cmp al, lmt
 jg nerror1
 sub al, 30h
 jmp prnt1

cnvb:
 call choice
 cmp al, 30h
 jl nerror1
 cmp al, lmt
 jg nerror1
 sub al, 30h
 jmp thous

thous:
 mul b1c
 mov bx, ax
 call choice
 cmp al, 30h
 jl nerror1
 cmp al, lmt
 jg nerror1
 sub al, 30h

hund:
 mul b1b
 add bx, ax
 call choice
 cmp al, 30h
 jl nerror1
 cmp al, lmt
 jg nerror1
 sub al, 30h

tens:
 mul b1a
 add bx, ax
 call choice
 cmp al, 30h
 jl nerror1
 cmp al, lmt
 jg nerror1
 sub al, 30h

ones:
 mov ah, 00h
 add bx, ax
 mov num, bx
   
 jmp prnt2

cnvc:
 call choice
 cmp al, 30h
 jl nerror
 cmp al, lmt
 jg ltr1a
 sub al, 30h
 jmp prnt1

ltr1a:
 cmp al, 41h
 jl nerror
 cmp al, 46h
 jg ltr1b
 sub al, 37h
 jmp prnt1

ltr1b:  
 cmp al, 61h
 jl nerror
 cmp al, 66h
 jg nerror
 sub al, 57h
 jmp prnt1
        
nerror: jmp nerr0r  
          
prnt1:        
 mov ah, 00h
 mov bx, ax
 mov num, bx
   
prnt2:
 mov dx, 1117h
 call setcur
 mov dx, offset nmsg5
 call outstr
        
 mov cx, 0
 mov mlt, 1
 mov tmp, 0
 mov ct, 0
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
 mov dl, bh
 call printchar
 mov dl, bl
 call printchar
        
 jmp nques  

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
 inc ct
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
 jmp nques
        
nexit:
 jmp exit

numcon endp

cls proc near
 mov ax, 0600h
 mov bh, 07h
 mov cx, 0000
 mov dx, 184Fh
 int 10h
 ret
cls endp

setcur proc near
 mov ah, 02
 mov bh, 00
 int 10h
 ret
setcur endp

outstr proc near
 mov ah, 09
 int 21h
 ret
outstr endp

printchar proc near
 mov ah, 02h
 int 21h
 ret
printchar endp

choice proc near
 mov ah, 01h
 int 21h
 ret
choice endp
end main