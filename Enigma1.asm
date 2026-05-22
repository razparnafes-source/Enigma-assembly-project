;0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

locals
dseg segment
;q = 10d
;a db q dup(?)
r1 db 6, 12, 8, 22, 18, 6, 3, 9, 10, 21, 24, 22, 5, 1, 15, 13, 22, 9, 9, 5, 1, 25, 23, 18, 25, 6
rev1 db 17, 17, 13, 11, 5, 20, 20, 4, 2, 23, 18, 20, 4, 14, 25, 8, 17, 21, 16, 3, 1, 25, 8, 1, 21, 4
r2 db 9, 24, 5, 0, 18, 11, 17, 1, 13, 6, 0, 13, 20, 15, 12, 16, 23, 20, 20, 24, 20, 6, 22, 23, 6, 20
rev2 db 14, 20, 11, 26, 20, 10, 6, 21, 25, 17, 26, 6, 6, 3, 6, 20, 15, 2, 4, 6, 3, 13, 8, 9, 13, 2
r3 db 19, 23, 4, 2, 16, 10, 17, 20, 14, 19, 20, 15, 0, 23, 20, 14, 24, 18, 3, 24, 17, 18, 20, 21, 9, 0
rev3 db 11, 6, 7, 12, 6, 24, 22, 17, 6, 8, 3, 9, 26, 8, 2, 16, 6, 2, 5, 7, 10, 23, 12, 9, 3, 26
reflect db 9, 4, 23, 15, 11, 22, 8, 14, 8, 17, 1, 25, 12, 6, 18, 15, 18, 3, 11, 20, 23, 12, 1, 25, 14, 3
k1 db 0
k2 db 0
k3 db 0
m1 db "1.SET ROTORS: NO CAPS. $"
m2 db "CSET: aaa$"
m3 db "Input:$"
m4 db "Output:$"
CSETPosition = 46d
LettersInLang = 26d
CapsPosition = 97d
;sentences (offset)
dseg ends
cseg segment
assume cs:cseg, ds:dseg

Rotor1 proc
push si
push dx
mov dl, LettersInLang
mov ah, 0
		jmp azx
asddd:	sub k1, 25d
		jmp xzz
azx:	sub dl, 2
		cmp dl, k1
		jc asddd
xzz:
		add dl, 2
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp nooo
@@begin:mov si, ax ;al
		sub si, CapsPosition
		add al, r1[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z' also LettersInLang + CapsPosition
		mov dl, LettersInLang
		jc @@toHigh
nooo:
		;מעבר בין רוטורים
		;וגם צריך שלפני זה יהיה את המציאה של הקיי של הרוטור הבא כדי שאוכל להשתמש בו במעבר
		mov ah, 0
	push ax

		jmp qw
qe:		add k2, 1
		jmp qr		
qw:		mov al, k1
		;div dl
		cmp al, 0
		jz qe
qr:	pop ax

;כאן המעבר עכשיו
		;al+(k2-k1)
	push dx
		jmp eye
highz:	add dh, LettersInLang
		sub dh, dl
		jmp endhh
eye:	mov dl, k1
		mov dh, k2
		cmp dl, dh
		jnc highz
		sub dh, dl
endhh:
		jmp jhg
tohighj:sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp taff
jhg:	add al, dh
		mov dl, 122d
		cmp dl, al
		jc tohighj
taff:
	pop dx
 call Rotor2
 pop dx
 pop si
ret
endp

Rotor2 proc
		jmp azx1
asddd1:	sub k2, LettersInLang
		jmp xzz1
azx1:	sub dl, 1
		cmp dl, k2
		jc asddd1
xzz1:
		add dl, 1
jmp @@begin
@@toHigh:sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp noooo
@@begin:mov si, ax
		sub si, CapsPosition
		add al, r2[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
noooo:
mov ah, 0
	push ax

		jmp qw1
qe1:	add k3, 1 
		jmp qr1
isk1:	mov al, k1
		;div dl
		cmp al, 0
		jz qe1
		jmp qr1
qw1:	mov al, k2 
		;div dl
		cmp al, 0
		jz isk1
qr1:	
	pop ax
	
	push dx
		jmp eyex
highzx:	add dh, LettersInLang
		sub dh, dl
		jmp endhhx
eyex:	mov dl, k2
		mov dh, k3
		cmp dl, dh
		jnc highzx
		sub dh, dl
endhhx:
		jmp jhgx
tohigxj:sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp taffx
jhgx:	add al, dh
		mov dl, 122d
		cmp dl, al
		jc tohigxj
taffx:
	pop dx

call Rotor3
ret
endp

Rotor3 proc
		jmp azx2
asddd2:	sub k3, LettersInLang
		jmp xzz2
azx2:	sub dl, 1
		cmp dl, k3
		jc asddd2
xzz2:
		add dl, 1
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp nooooo
@@begin:mov si, ax
		sub si, CapsPosition
		
		add al, r3[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
nooooo:
push dx
		jmp rrrr
wwww:	add al, LettersInLang
		jmp tttt
rrrr:	sub al, k3
		mov dl, 97
		cmp al, dl
		jc wwww
tttt:
pop dx
call Reflector
ret
endp

Reflector proc
mov ah, 0
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp no
@@begin:	mov si, ax
		sub si, CapsPosition
		add al, reflect[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
		;call opposite rotors
no:
	push dx
		jmp jhgfd
hjhj:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp opoi
jhgfd:	add al, k3
		mov dl, 122d
		cmp dl, al
		jc hjhj
opoi:
	pop dx
call RevRotor3
ret
endp

RevRotor3 proc
mov ah, 0
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp noo
@@begin:mov si, ax
		sub si, CapsPosition
		add al, rev3[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
		noo:
	push dx
		jmp e1
h1:		add dh, LettersInLang
		sub dh, dl
		jmp en1
e1:		mov dl, k3
		mov dh, k2
		cmp dl, dh
		jnc h1
		sub dh, dl
en1:
		jmp jhg1
toh1:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp taf1f
jhg1:	add al, dh
		mov dl, 122d
		cmp dl, al
		jc toh1
taf1f:
		
	pop dx
 call RevRotor2
ret
endp

RevRotor2 proc
mov ah, 0
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp moo
@@begin:	mov si, ax
		sub si, CapsPosition
		add al, rev2[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
		moo:
	push dx
		jmp e2
h2:		add dh, LettersInLang
		sub dh, dl
		jmp en2
e2:		mov dl, k2
		mov dh, k1
		cmp dl, dh
		jnc h2
		sub dh, dl
en2:
		jmp jhg2
toh2:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp taf2f
jhg2:	add al, dh
		mov dl, 122d
		cmp dl, al
		jc toh2
taf2f:
		
	pop dx
 call RevRotor1
ret
endp

RevRotor1 proc
mov ah, 0
jmp @@begin
@@toHigh:	sub al, CapsPosition
		sub al, LettersInLang
		add al, CapsPosition
		jmp mooo
@@begin:	mov si, ax
		sub si, CapsPosition
		add al, rev1[si]
		mov dl, 122d
		cmp dl, al ; 122d = 'z'
		mov dl, LettersInLang
		jc @@toHigh
		mooo:
ret
endp

RotorSettings proc
jmp readd
equals:	mov al, 0	
jmp donezo	
readd:	cmp al, 'a'
		jz equals
		sub al, 'a'
		;k is difference. it return al as the difference
donezo:
ret
endp
CRotorSettings proc
push dx
push ax
		mov al, k1
		add al, CapsPosition
		mov dl, CSETPosition
		mov dh, 0
		mov ah, 2
		int 10h
		mov dl, al
		int 21h
		mov al, k2
		add al, CapsPosition
		mov dl, al
		int 21h
		mov al, k3
		add al, CapsPosition
		mov dl, al
		int 21h
pop ax
pop dx
ret
endp
start:	mov ax, dseg
		mov ds, ax

		mov ah, 2
		mov cl, 25d
		mov dl, 10
		
clear:	int 21h
		dec cl
		jnz clear

;rotor settinf func
		mov ah, 2
		mov dl, 10d
		mov dh, 8
		int 10h
		mov dx, offset m3
		mov ah, 9
		int 21h
		mov ah, 2
		mov dh, 8
		mov dl, 30d
		int 10h
		mov dx, offset m4
		mov ah, 9
		int 21h
		mov ah, 2
		mov dl, 40d
		mov dh, 0
		int 10h
		mov dx, offset m2
		mov ah, 9
		int 21h
		
sr:		mov si, 0
		mov ah, 2
		mov dl, 0
		mov dh, 0
		int 10h
		
		mov dx, offset m1
		mov ah, 9
		int 21h
		
		mov ah, 1
		int 21h
		call RotorSettings
		mov k1, al
		int 21h
		call RotorSettings
		mov k2, al
		int 21h
		call RotorSettings
		mov k3, al
		call CRotorSettings
		mov dh, 10d
Write:	mov ax, si
		mov dl, 5d
		div dl
		cmp ah, 0
		jz spck
bbb:	mov ah, 2
		mov bx, si
		mov dl, bl
		add dl, 9d
		int 10h
		mov ah, 1
		int 21h
		cmp al, 01bh
		jz endindd
		cmp al, 32d
		jz sr
;		mov a[si], al
		call Rotor1;every four ' ' and after 12 enter
		inc k1
		mov ah, 2
		mov bx, si
		mov dl, bl
		add dl, 29d;add
		int 10h
		mov dl, al
		mov ah, 2
		int 21h
		inc si
		call CRotorSettings
;		cmp al, 01bh ;its not original al though
		mov ax, si
		mov dl, 20d
		div dl
		cmp ah, 0
		jz plake

		
	jnz write
spck: 	inc si
		mov ah, 2
		mov bx, si
		mov dl, bl
		add dl, 10d;add
		int 10h
		mov dl, ' '
		int 21h
		mov ah, 2
		mov bx, si
		mov dl, bl
		add dl, 30d;add
		int 10h
		mov dl, ' '
		int 21h
	;	inc si
		jmp bbb
plake:	inc dh
		mov si, 1
		jmp bbb
endindd:
		int 3
cseg ends
end start