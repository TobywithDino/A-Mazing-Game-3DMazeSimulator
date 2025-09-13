include Irvine32.inc

GetNormalize PROTO, a:REAL4, b:REAL4

GetTan PROTO, angle:WORD

GetMoveDir PROTO, angle:WORD, moveDir:PTR COORD

World2Map PROTO, pPos:COORD, mPos:PTR COORD

GetMapXY PROTO, map:BYTE, X:WORD, Y:WORD

GetMapSize PROTO, map:BYTE, mapSize:PTR COORD

SetMapAtXY PROTO, x:WORD, y:WORD

GetWallSymbol PROTO, wFace:BYTE, height:BYTE, maxHeight:WORD, symbol:PTR BYTE, nMode:BYTE

.data

pressedKey BYTE ?
inHandle DWORD ?
playerInputInfo INPUT_RECORD <>
keyInputInfo KEY_EVENT_RECORD <>
bytesRead DWORD 0
key_Space BYTE 0
key_ESC BYTE 0
key_W BYTE 0
key_A BYTE 0
key_S BYTE 0
key_D BYTE 0
key_Q BYTE 0
key_E BYTE 0
mapSize COORD <?,?>
symbol BYTE "?"
.code

fCOORD struct
	x REAL4 ?
	y REAL4 ?
fCOORD ends

InitUpdate PROC USES eax
	invoke GetStdHandle, STD_INPUT_HANDLE
	mov inHandle, eax
	invoke SetConsoleMode, inHandle, ENABLE_WINDOW_INPUT
	invoke SetConsoleMode, inHandle, ENABLE_MOUSE_INPUT ; IT DIDNT WORK SOMEHOW
	

	ret
InitUpdate ENDP

GetPlayerInput_FromBuffer PROC USES ecx esi
	invoke ReadConsoleInput, inHandle, OFFSET playerInputInfo, 128, OFFSET bytesRead
	mov ecx, bytesRead
	mov esi, OFFSET playerInputInfo

L1:
	.IF WORD PTR [esi] == MOUSE_EVENT
		call dumpregs
		call crlf
		jmp Next_Loop
	.ENDIF
	.IF WORD PTR [esi] == KEY_EVENT
		mov eax,  [esi + SIZEOF DWORD]
		mov DWORD PTR keyInputInfo, eax
		call UpdatePlayerInput
		jmp Next_Loop
	.ENDIF
	
Next_Loop:
	add esi, SIZEOF INPUT_RECORD
	loop L1

	ret
GetPlayerInput_FromBuffer ENDP

UpdatePlayerInput PROC USES eax
	movzx eax, keyInputInfo.wVirtualKeyCode
	.IF keyInputInfo.bKeyDown
		.IF keyInputInfo.wVirtualKeyCode == VK_SPACE
			mov key_Space, 1
			jmp E
		.ENDIF
		.IF keyInputInfo.wVirtualKeyCode == VK_ESCAPE
			mov key_ESC, 1
			jmp E
		.ENDIF
		mov ax, 57h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_W, 1
			jmp E
		.ENDIF
		mov ax, 41h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_A, 1
			jmp E
		.ENDIF
		mov ax, 53h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_S, 1
			jmp E
		.ENDIF
		mov ax, 44h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_D, 1
			jmp E
		.ENDIF
		mov ax, 51h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_Q, 1
			jmp E
		.ENDIF
		mov ax, 51h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_E, 1
			jmp E
		.ENDIF
	.ENDIF

	.IF !keyInputInfo.bKeyDown
		.IF keyInputInfo.wVirtualKeyCode == VK_SPACE
			mov key_Space, 0
			jmp E
		.ENDIF
		.IF keyInputInfo.wVirtualKeyCode == VK_ESCAPE
			mov key_ESC, 0
			jmp E
		.ENDIF
		.IF keyInputInfo.wVirtualKeyCode == VK_ESCAPE
			mov key_ESC, 0
			jmp E
		.ENDIF
		mov ax, 57h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_W, 0
			jmp E
		.ENDIF
		mov ax, 41h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_A, 0
			jmp E
		.ENDIF
		mov ax, 53h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_S, 0
			jmp E
		.ENDIF
		mov ax, 44h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_D, 0
			jmp E
		.ENDIF
		mov ax, 51h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_Q, 0
			jmp E
		.ENDIF
		mov ax, 51h
		.IF keyInputInfo.wVirtualKeyCode == ax
			mov key_E, 0
			jmp E
		.ENDIF
	.ENDIF
E:
	ret
UpdatePlayerInput ENDP

GetPlayerInput_ReadChar PROC USES eax
	call ReadChar
	mov pressedKey, al
	ret
GetPlayerInput_ReadChar ENDP

GetPlayerInput_ReadKey PROC USES eax

	call ReadKey
	mov pressedKey, al

	ret
GetPlayerInput_ReadKey ENDP

SetMode PROC USES esi eax,
	fishEyeMode:PTR BYTE,
	NightMode:PTR BYTE,
	HUDMode:PTR BYTE

	.IF (pressedKey == "f" || pressedKey == "F")
		mov esi, fishEyeMode
		mov al, BYTE PTR [esi]
		cmp al, "1"
		je Fmode
		jmp NoN
		Fmode:
			mov al, "0"
			jmp SetF
NoF:
		mov al, "1"
		
		SetF:
		mov BYTE PTR [esi], al
	.ENDIF

	.IF (pressedKey == "n" || pressedKey == "N")
		mov esi, nightMode
		mov al, BYTE PTR [esi]
		cmp al, "1"
		je Nmode
		jmp NoN
		Nmode:
			mov al, "0"
			jmp SetN
NoN:
		mov al, "1"
		
		SetN:
		mov BYTE PTR [esi], al
	.ENDIF

	.IF (pressedKey == "h" || pressedKey == "H")
		mov esi, HUDMode
		mov al, BYTE PTR [esi]
		cmp al, "1"
		je Hmode
		jmp NoH
		Hmode:
			mov al, "0"
			jmp SetH
NoH:
		mov al, "1"
		
		SetH:
		mov BYTE PTR [esi], al
	.ENDIF
	ret
SetMode ENDP

UpdateMap PROC USES esi eax, 
	map:PTR BYTE
	mov esi, map
	.IF key_A == 1
		dec BYTE PTR [esi]
		.IF BYTE PTR [esi] > 10
			mov BYTE PTR [esi], 0
		.ENDIF
	.ENDIF
	.IF key_D == 1
		inc BYTE PTR [esi]
		.IF BYTE PTR [esi] > 5
			dec BYTE PTR [esi]
		.ENDIF
	.ENDIF
	ret
UpdateMap ENDP

UpdateAngle PROC USES esi eax, 
	pAngle:PTR WORD,
	pRotS:REAL4

	LOCAL tmpAngle:WORD
	mov esi, pAngle
	mov ax, WORD PTR [esi]
	mov tmpAngle, ax

	.IF pressedKey == 'e' || pressedKey == 'E' 
		fild tmpAngle	; ST(0) = pAngle
		fadd pRotS		; ST(0) = pAngle + pRots
		fistp tmpAngle	; tmpAngle = pAngle + pRots (Integer)
		.IF tmpAngle >= 360
			mov tmpAngle, 0
		.ENDIF
	.ENDIF

	.IF pressedKey == 'q' || pressedKey == 'Q' 
		fild tmpAngle	; ST(0) = pAngle	
		fsub pRotS		; ST(0) = pAngle - pRots
		fistp tmpAngle	; tmpAngle = pAngle - pRots (Integer)
		.IF tmpAngle > 1000 ; if tmpAngle is negative, tmpAngle will be greater than 1000
			mov tmpAngle, 359
		.ENDIF
	.ENDIF

	mov ax, tmpAngle
	mov WORD PTR [esi], ax
	ret
UpdateAngle ENDP

UpdatePlayer PROC USES esi eax, 
	fpPos:PTR fCOORD,
	pPos:PTR COORD,
	pMovS:REAL4,
	pAngle:PTR WORD,
	pRotS:REAL4,
	pMoveDir:PTR COORD,
	mPos:PTR COORD,
	map:BYTE
	Local dMove:fCOORD
	Local tmpPos:COORD


	; rotate angle left or right
	invoke UpdateAngle, pAngle, pRotS

	; get move direction, ax = *pAngle
	mov esi, pAngle
	mov ax, [esi]
	invoke GetMoveDir, ax, pMoveDir

	; get tangent(ax), store it in ST(0)
	invoke GetTan, ax
	fabs									; ST(0) = |tan(ax)|
	fld1									; ST(0) = 1.0, ST(1) = |tan(ax)|

	; get dmove from ST(0), ST(1)
	fstp dMove.x							; dMove.x = 1.0
	fstp dMove.y							; dMove.y = |tan(pAngle)|
	invoke GetNormalize, dMove.x, dMove.y	; normalized dMove into (u,v), ST(0) = u, ST(1) = v
	mov esi, pMoveDir
	fimul WORD PTR [esi]					; u *= moveDir.x
	fmul pMovS								; u *= pMovS
	fstp dMove.x							; dMove.x = u
	fimul WORD PTR [esi + SIZEOF WORD]		; v *= moveDir.y
	fmul pMovS								; v *= pMovS
	fstp dMove.y							; dMove.y = v

	; move forward
	.IF pressedKey == 'w' || pressedKey == 'W' 
		mov esi, fpPos
		fld REAL4 PTR [esi]					; ST(0) = *fpPos.x
		fadd dMove.x						; ST(0) += dMove.x
		fld REAL4 PTR [esi]					; ST(1) = ST(0) = *fpPos.x
		fadd dMove.x						; ST(0) += dMove.x

		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = *fpPos.y, ST(1) = ST(2) = *fpPos.x
		fadd dMove.y						; ST(0) += dMove.y
		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = ST(1) = *fpPos.y, ST(2) = ST(3) = *fpPos.x
		fadd dMove.y						; ST(0) += dMove.y
		jmp Check_Hit_Wall_Y
	.ENDIF

	; move backward
	.IF pressedKey == 's' || pressedKey == 'S' 
		mov esi, fpPos
		fld REAL4 PTR [esi]					; ST(0) = *fpPos.x
		fsub dMove.x						; ST(0) -= dMove.x
		fld REAL4 PTR [esi]					; ST(1) = ST(0) = *fpPos.x
		fsub dMove.x						; ST(0) -= dMove.x

		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = *fpPos.y, ST(1) = ST(2) = *fpPos.x
		fsub dMove.y						; ST(0) -= dMove.y
		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = ST(1) = *fpPos.y, ST(2) = ST(3) = *fpPos.x
		fsub dMove.y						; ST(0) -= dMove.y
		jmp Check_Hit_Wall_Y
	.ENDIF

	; get move direction SIDE WAY, ax = *pAngle + 90
	mov esi, pAngle
	mov ax, [esi]
	add ax, 90
	.IF ax > 360
		sub ax, 360
	.ENDIF
	invoke GetMoveDir, ax, pMoveDir

	; get tangent(ax), store it in ST(0)
	invoke GetTan, ax
	fabs									; ST(0) = |tan(ax)|
	fld1									; ST(0) = 1.0, ST(1) = |tan(ax)|

	; get dmove from ST(0), ST(1)
	fstp dMove.x							; dMove.x = 1.0
	fstp dMove.y							; dMove.y = |tan(pAngle)|
	invoke GetNormalize, dMove.x, dMove.y	; normalized dMove into (u,v), ST(0) = u, ST(1) = v
	mov esi, pMoveDir
	fimul WORD PTR [esi]					; u *= moveDir.x
	fmul pMovS								; u *= pMovS
	fstp dMove.x							; dMove.x = u
	fimul WORD PTR [esi + SIZEOF WORD]		; v *= moveDir.y
	fmul pMovS								; v *= pMovS
	fstp dMove.y							; dMove.y = v

	; move right
	.IF pressedKey == 'd' || pressedKey == 'D' 
		mov esi, fpPos
		fld REAL4 PTR [esi]					; ST(0) = *fpPos.x
		fadd dMove.x						; ST(0) += dMove.x
		fld REAL4 PTR [esi]					; ST(1) = ST(0) = *fpPos.x
		fadd dMove.x						; ST(0) += dMove.x

		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = *fpPos.y, ST(1) = ST(2) = *fpPos.x
		fadd dMove.y						; ST(0) += dMove.y
		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = ST(1) = *fpPos.y, ST(2) = ST(3) = *fpPos.x
		fadd dMove.y						; ST(0) += dMove.y
		jmp Check_Hit_Wall_Y
	.ENDIF

		; move left
	.IF pressedKey == 'a' || pressedKey == 'A' 
		mov esi, fpPos
		fld REAL4 PTR [esi]					; ST(0) = *fpPos.x
		fsub dMove.x						; ST(0) -= dMove.x
		fld REAL4 PTR [esi]					; ST(1) = ST(0) = *fpPos.x
		fsub dMove.x						; ST(0) -= dMove.x

		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = *fpPos.y, ST(1) = ST(2) = *fpPos.x
		fsub dMove.y						; ST(0) -= dMove.y
		fld REAL4 PTR [esi + SIZEOF REAL4]	; ST(0) = ST(1) = *fpPos.y, ST(2) = ST(3) = *fpPos.x
		fsub dMove.y						; ST(0) -= dMove.y
		jmp Check_Hit_Wall_Y
	.ENDIF

jmp Update_pPos

Check_Hit_Wall_Y:
	; initialize tmpPos to pPos
	mov esi, pPos
	mov ax, WORD PTR [esi]
	mov tmpPos.x, ax
	mov ax, WORD PTR [esi + SIZEOF WORD]
	mov tmpPos.y, ax

	; ST(0) = ST(1) = new fpPos.y 
	push tmpPos.y								; store tmpPos.y original value
	fisttp tmpPos.y								; tmpPos.y = (int)new fpPos.y, ST(0) = new fpPos.y

	invoke World2Map, tmpPos, mPos				; mPos = World2Map(tmpPos)
	mov esi, mPos
	
	invoke GetMapXY, map, WORD PTR [esi], WORD PTR [esi + SIZEOF WORD]	;esi = map value

	.IF BYTE PTR [esi] == '0'					; if map value is walkable, update fpPos.y
		mov esi, fpPos
		fstp REAL4 PTR [esi + SIZEOF REAL4]		; *fpPos.y = new fpPos.y. ST(0) = ST(1) = new fpPos.x
		jmp Check_Hit_Wall_X
	.ENDIF
	fistp tmpPos.y								; ST(0) = ST(1) = new fpPos.x, pop to tmpPos.y does not matter

Check_Hit_Wall_X:
	pop tmpPos.y								;return to original value

	; ST(0) = ST(1) = new fpPos.x 
	push tmpPos.x								; store tmpPos.x original value
	fisttp tmpPos.x								; tmpPos.x = (int)new fpPos.x, ST(0) = new fpPos.x
	invoke World2Map, tmpPos, mPos				; mPos = World2Map(tmpPos)
	mov esi, mPos
	invoke GetMapXY, map, WORD PTR [esi], WORD PTR [esi + SIZEOF WORD]	;esi = map value
	.IF BYTE PTR [esi] == '0'					; if map value is walkable, update fpPos.x
		mov esi, fpPos
		fstp REAL4 PTR [esi]					; *fpPos.x = new fpPos.x. FPU stack empty
		jmp Update_pPos
	.ENDIF
	fistp tmpPos.y								; FPU stack empty, pop to tmpPos.y does not matter

Update_pPos:
	; move player with (INT)pPos from updated (FLOAT)fpPos
	mov esi, fpPos
	fld REAL4 PTR [esi]

	mov esi, pPos
	fisttp tmpPos.x							; tmpPos.x = *fpPos.x
	mov ax, tmpPos.x						; ax = tmpPos.x
	mov [esi], ax							; *pPos.x = ax

	mov esi, fpPos
	fld REAL4 PTR [esi+SIZEOF REAL4]

	mov esi, pPos				
	fisttp tmpPos.y							; tmpPos.y = *fpPos.y
	mov ax, tmpPos.y						; ax = tmpPos.y
	mov [esi+SIZEOF WORD], ax				; *pPos.y = ax

	; assign value of World2Map to mPos
	invoke World2Map, tmpPos, mPos
	ret
UpdatePlayer ENDP

CheckGameOver PROC USES esi,
	state:PTR BYTE
	mov esi, state

	.IF pressedKey == 27
		mov BYTE PTR [esi], 3	; 3 = OVER
	.ENDIF
	ret
CheckGameOver ENDP

CheckGameStart PROC USES esi eax ebx,
	state:PTR BYTE,
	mPos:COORD,
	startPos:PTR COORD

	mov esi, state

	.IF pressedKey == ' '
		mov BYTE PTR [esi], 2	; 2 = GAME
		movzx eax, mPos.x
		movzx ebx, mPos.y
		
		shl eax, 5	; *= 32
		inc eax
		shl ebx, 5
		inc ebx
		mov esi, startPos
		mov WORD PTR [esi], ax
		mov WORD PTR [esi + SIZEOF WORD], bx


	.ENDIF
	ret
CheckGameStart ENDP

CheckSettingStart PROC USES esi,
	state:PTR BYTE
	mov esi, state

	.IF pressedKey == ' '
		mov BYTE PTR [esi], 1	; 1 = Setting
	.ENDIF
	ret
CheckSettingStart ENDP

UpdateWallBuffer PROC USES esi ecx eax ebx edx ,
	height:BYTE,
	offsetWallBuffer:BYTE,
	screenBuffer:PTR BYTE,
	maxHeight:WORD,
	pFOV:BYTE,		; width of buffer
	wallFace:BYTE,
	nMode:BYTE

	local halfMaxHeight:BYTE
	local ith:BYTE

	mov al, BYTE PTR maxHeight
	shr al, 1
	mov halfMaxHeight, al

	mov esi, screenBuffer					; ESI = screenBuffer[0]
	movzx eax, offsetWallBuffer
	mov bl, 2
	mul bl
	add esi, eax						; ESI = screenBuffer[offsetWallBuffer]
	mov al, pFOV
	mul bl
	mov pFOV, al

	mov ecx, 0
	mov cl, BYTE PTR maxHeight  					; loop buffer for maxHeight time
	mov al, height						; al = height
	shr al, 1							; al /= 2, al = height/2
	mov ith, 0

L1:	
	mov bl, ith
	.IF bl <= halfMaxHeight
		mov bh, halfMaxHeight
		sub bh, ith						; bh stands for the height of the current screenBuffer from center above
		jmp Comp
	.ENDIF
	mov bh, ith
	sub bh, halfMaxHeight				; bh stands for the height of the current screenBuffer from center below

Comp:
	cmp bh, al
	jg No_Wall							; if current screenBuffer is higher than height/2
	pushad						; I dont know why the uses did not work. So just to push it...
	invoke GetWallSymbol, wallFace, height, maxHeight, OFFSET symbol, nMode
	mov ah, symbol
	mov BYTE PTR [esi], ah
	mov BYTE PTR [esi+1], ah
	popad
	jmp Next_Loop

No_Wall:
	;mov bl, ith
	; Sky
	;.IF bl <= halfMaxHeight
		mov BYTE PTR [esi], " "
		mov BYTE PTR [esi+1], " "
		;jmp Next_Loop
	;.ENDIF
	
	; Floor
	;push ax
	;movzx ax, ith
	;mov bl, 2
	;div bl
	;cmp ah, 0
	;pop ax
	;je isEven
	;mov BYTE PTR [esi], "."
	;mov BYTE PTR [esi+1], " "
	;jmp Next_Loop
;isEven:
	;mov BYTE PTR [esi], " "
	;mov BYTE PTR [esi+1], "."

Next_Loop:
	inc ith
	movzx edx, pFOV
	add esi, edx
	loop L1
	
	
	ret
UpdateWallBuffer  ENDP

; Update mini map on screen buffer at x y
UpdateMapBuffer PROC USES esi edi edx eax ebx ecx,
	screenBuffer:PTR BYTE,
	pFOV:BYTE,			; width of buffer
	map:BYTE,
	x:WORD,
	y:WORD,
	HUDMode:BYTE

	LOCAL curX:DWORD

	cmp HUDMode, "0"
	je E

	mov edi, screenBuffer
	movzx ebx, pFOV
	shl ebx, 1	; Since we have " ", we are 2 time wider than pFOV
	
	; eax = y * pFOV
	xor eax, eax	; eax = 0
	movzx ecx, y
	cmp ecx, 0
	je Goto_xy
Add_Width:
	add eax, ebx
	loop Add_Width
	
; edi = &screenBuffer + y * fPOV + x
Goto_xy:
	add edi, eax
	movzx eax, x
	add edi, eax

	invoke GetMapXY, map, 0, 0	; ESI = &map0
	dec esi
	mov curX, 0

Next_Pixel:
	inc esi
	.IF BYTE PTR [esi] == "1"
		mov al, "#"
	.ENDIF
	.IF BYTE PTR [esi] == "0"
		mov al, "."
	.ENDIF
	.IF BYTE PTR [esi] == "N"
		sub edi, curX	; Reset x
		mov curX, 0
		add edi, ebx	; Go to next line
		jmp Next_Pixel
	.ENDIF
	.IF BYTE PTR [esi] == "Z"
		jmp E
	.ENDIF

Update:
	mov BYTE PTR [edi], al
	mov BYTE PTR [edi+1], " "
	inc edi
	inc edi
	inc curX
	inc curX
	jmp Next_Pixel

E:
	ret
UpdateMapBuffer ENDP

; Use mPos to move. Different from UpdatePlayer, which use fPos  
UpdateSetter PROC USES esi eax ebx,
	mPos:PTR COORD,
	map:BYTE

	invoke GetMapSize, map, OFFSET mapSize


	mov esi, mPos
	mov ax, WORD PTR [esi + SIZEOF WORD] 
	.IF (pressedKey == 'w' || pressedKey == 'W') && ax > 1
		dec WORD PTR [esi + SIZEOF WORD]
	.ENDIF
	mov bx, mapSize.y
	sub bx, 2
	.IF ((pressedKey == 's' || pressedKey == 'S') && (ax < bx))
		inc WORD PTR [esi + SIZEOF WORD]
	.ENDIF
	mov ax, WORD PTR [esi] 
	.IF (pressedKey == 'a' || pressedKey == 'A' ) && ax > 1
		dec WORD PTR [esi]
	.ENDIF
	mov bx, mapSize.x
	sub bx, 3
	.IF (pressedKey == 'd' || pressedKey == 'D' ) &&  (ax < bx)
		inc WORD PTR [esi]
	.ENDIF

	mov esi, mPos
	mov ax, WORD PTR [esi]
	mov bx, WORD PTR [esi + SIZEOF WORD]
	.IF (pressedKey == "E"|| pressedKey == "e")
		invoke SetMapAtXY, ax, bx
	.ENDIF

	ret
UpdateSetter ENDP
end