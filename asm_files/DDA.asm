include Irvine32.inc

D2R PROTO, degree:WORD
Pyth PROTO, a:REAL4, b:REAL4
GetMapXY PROTO, map:BYTE, X:WORD, Y:WORD
GetOffset PROTO, angle:WORD, pPos:COORD
GetTan PROTO, a:WORD
GetPyth PROTO, a:REAL4, b:REAL4
GetMoveDir PROTO, angle:WORD, dir:PTR COORD
World2Map PROTO, pPos:COORD, mPos:PTR COORD
UpdateWallBuffer PROTO, height:BYTE, offsetWallBuffer:BYTE, screenBuffer:PTR BYTE, maxHeight:WORD, pFOV:BYTE, wallFace:BYTE, nMode:Byte

.data 

xLength REAL4 0.0 ; x length
yLength REAL4 0.0 ; y length
xdy REAL4 0.0	 ; the X with one step of y
ydx REAL4 0.0     ; the y with one step of x
ldX REAL4 0.0     ; How much lenth it add wtih one step of x   
ldY REAL4 0.0     ; How much lenth it add wtih one step of y
offsetPos COORD <0,0>     ; the offset for the first step
moveDir COORD <0,0>        ; the move direction
distance REAL4 ?
wallHeight WORD ?
mapGridSize WORD 32
ftmp REAL4 ?
fBig REAL4 10000.0
fOne REAL4 1.0
bSymbols BYTE "LSSEETT88BBNN&&@@",0
dSymbols BYTE "`''^^::;;//LLLFFF",0
bSymbol BYTE "W"
dSymbol BYTE "/"
wallFace BYTE ?
wallSymbol BYTE ?

.code

; get wall symbol by wallFace and distance
GetWallSymbol PROC USES eax esi, 
    wFace:BYTE,
	height:BYTE,
	maxHeight:WORD,
	symbol:PTR BYTE,
	nMode:BYTE
	
	LOCAL wTmp:WORD

	; symbol index =  symbolLength * ( height / maxHeight ) - 1
	movzx ax, height
	mov wTmp, ax
	fild wTmp
	fild maxHeight
	fdivp
	fwait
	mov wTmp, LENGTHOF bSymbols
	dec wTmp  ; There is a 0 in the end
	fild wTmp
	fmulp
	fistp wTmp
	dec wTmp  ; index start from 0
	fwait
	movzx eax, wTmp

	; if wall face if vertical, brighter
	cmp wFace, "V"
	je V
	; if wall face is horizontal, darker
	.IF nMode == "0"
		mov esi, OFFSET dSymbol
		mov eax, 0
		jmp Set
	.ENDIF
	mov esi, OFFSET dSymbols
	jmp Set
V:	
	.IF nMode == "0"
		mov esi, OFFSET bSymbol
		mov eax, 0
		jmp Set
	.ENDIF
    mov esi, OFFSET bSymbols
Set:
    add esi, eax
	mov al, BYTE PTR [esi]
	mov esi, symbol
	mov BYTE PTR [esi], al
E:
	ret
GetWallSymbol ENDP

; Cast ray and return the distance by ST(0)
CastRay PROC USES eax ebx esi,
	pAngle:WORD,
    angle:WORD,
	pPos:COORD,
	mPos:COORD,
	fishEyeMode:BYTE
	; reset to zero
	fldz
	fst xLength
	fstp yLength

	; get offsetPos
	invoke GetOffset, angle, pPos

	; xlength = offsetPos.x for straight x
	fild offsetPos.x
	fstp xLength

	; ylength = offsetPos.y for straight y
	fild offsetPos.y
	fstp yLength
	
	; get xdy ydx value
	invoke GetTan, angle
	fabs ; we just want the ratio

	; check if tan == 0
	ftst
	fstsw ax
	fwait
	sahf
	jne notZero
	fstp ydx ; just to clear fpu
	fld fBig
	fst ldy
	fstp yLength
	fld1
	fstp ldx
	fwait
	jmp isZero

	notZero:
	fst ydx
	fld1	; for reciprocal
	fdivrp	; cauculate reciprocal
	fstp xdy
	fwait

	; get ldy yLength
	invoke GetPyth, fOne, xdy
	fst ldy
	fild offsetPos.y
	fmulp
	fstp yLength
	;get ldx xLength 
	invoke GetPyth, fOne, ydx
	fst ldx
	fild offsetPos.x
	fmulp
	fstp xLength
	fwait

	isZero:
	
	; get the direction of xdy ydx
	invoke GetMoveDir, angle, OFFSET moveDir

    castForward:
	fld xLength
	fld yLength
	
	fcompp    ; compare ST(0) with ST(1) i.e. y with x
	fstsw ax	; retrieve comparison result in the AX register
	fwait
	sahf		; load Flags from AH
	jb goY

	; xLength <= yLength
	goX:
		; mPos.x += moveDir.x
		mov ax, moveDir.x
	    add mPos.x, ax
		; distance = xLength
		fld xLength
		fstp distance
		; xLength += 32 * ldx
		fild mapGridSize
		fld ldx
		fmul
		fadd xLength
		fstp xLength
		fwait
		mov wallFace, "V"
        jmp check

	; yLength < xLength
	goY:
		; mPos.y += moveDir.y
		mov ax, moveDir.y
	    add mPos.y, ax
		; distance = yLength
		fld yLength
		fstp distance
		; yLength += 32 * ldy
		fild mapGridSize
		fld ldy
		fmul
		fadd yLength
		fstp yLength
		fwait
		mov wallFace, "H"

	check:
		invoke getMapXY, 0, mPos.x, mPos.y
		mov al, BYTE PTR [esi]
		cmp al, "0"
		je castForward ; if does not hit the wall, keep casting ray
	
	; disable fisheye effect
	mov ax, pAngle
	sub ax, angle
	.IF fishEyeMode == "0"
		invoke D2R, ax
		fcos
		fabs
		fmul distance
		fwait
		jmp E
	.ENDIF
	fld distance
E:
	ret
CastRay ENDP

; Get the initial offset. Save output in offsetPos
GetOffset PROC USES eax ebx ecx edx esi,
    angle:WORD,
	pPos:COORD

	mov eax, 0
	mov edx, 0
	mov cx, 32d

	; pPos.x %= 32
	mov ax, pPos.x
	;call DumpRegs
	div cl						; remainder in ah
	mov al, ah
	mov ah, 0					; eax is the pPos.x % 32
	mov offsetPos.x, ax

	; if angle < 90 or angle > 270, offset.x = 32 - pPos.x % 32
	.IF(angle > 270 || angle < 90)
		mov bx, cx
		sub bx, ax
		mov offsetPos.x, bx
	.ENDIF

	mov eax, 0
	mov edx, 0
	mov cx, 32

	; pPos.y %= 32
	mov ax, pPos.y
	div cl						; remainder in ah
	mov al, ah
	mov ah, 0					; eax is the pPos.y % 32
	mov offsetPos.y, ax
	; if angle > 180, offset.y = 32 - pPos.y % 32
	.IF(angle < 180)
		mov bx, cx
		sub bx, ax
		mov offsetPos.y, bx
	.ENDIF

	ret
GetOffset ENDP

; Get the wallHeight according to distance
GetWallHeight PROC USES eax,
	maxWallHeight:WORD,
	dist:REAL4

	LOCAL wTmp:word 
	; WallHeight = 70 * (32/distance), where 70 is the screen height
	fild maxWallHeight
	mov ax, 32
	mov wTmp, ax
	fild wTmp
	fld dist
	fdivp
	fmulp
	fwait
	fistp wallHeight
	mov ax, maxWallHeight
	cmp wallHeight, ax
	jbe E
	mov wallHeight, ax

	E:	
	ret
GetWallHeight ENDP

; Cast fFOV number of rays and update screenBuffer
CastRays PROC USES ecx eax ebx, 
	pFOV:BYTE,
	pAngle:WORD,
	pPos:COORD,
	mPos:COORD,
	maxWallHeight:WORD,
	screenBuffer:PTR BYTE,
	fishEyeMode:BYTE,
	nightMode:BYTE
	
	LOCAL angle:WORD
	LOCAL ith:BYTE

	movzx ecx, pFOV
	mov ax, pAngle
	mov angle, ax
	movzx ax, pFOV
	mov bl, 2
	div bl
	movzx bx, al
	sub angle, bx
	mov ith, 0

Looping:
	; fix angle
	mov ax, angle
	cmp ax, 0
	jl Below
	cmp ax, 360
	jge Over
	jmp Cast

Looper:
	jmp Looping
Below:
	add ax, 360
	jmp Cast
Over:
	sub ax, 360

Cast:
	mov angle, ax
	invoke CastRay, pAngle, angle, pPos, mPos, fishEyeMode	; cast ray and store distance in ST(0)
	fstp distance						; store ST(0) into distance
	invoke GetWallHeight, maxWallHeight, distance	; get wallHeight by distance , place it in ST(0)
	invoke UpdateWallBuffer, BYTE PTR wallHeight, ith, screenBuffer, maxWallHeight, pFOV, wallFace, nightMode	; store wall info into wallBuffer
	inc angle
	inc ith
	loop Looper

	ret
CastRays ENDP

END