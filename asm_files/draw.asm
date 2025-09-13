include Irvine32.inc

GetMapXY PROTO, map:BYTE, X:WORD, Y:WORD
GetMapSize PROTO, map:BYTE, mapSize:PTR COORD

.data 

chooseMapS BYTE "Choose Map: ", 0
gameTitles1	BYTE "  ________          _____ ______   ________  ________  ___  ________   ________          ________  ________  _____ ______   _______       ", 0
gameTitles2	BYTE " |\   __  \        |\   _ \  _   \|\   __  \|\_____  \|\  \|\   ___  \|\   ____\        |\   ____\|\   __  \|\   _ \  _   \|\  ___ \      ", 0
gameTitles3	BYTE " \ \  \|\  \       \ \  \\\__\ \  \ \  \|\  \\|___/  /\ \  \ \  \\ \  \ \  \___|        \ \  \___|\ \  \|\  \ \  \\\__\ \  \ \   __/|     ", 0
gameTitles4	BYTE "  \ \   __  \       \ \  \\|__| \  \ \   __  \   /  / /\ \  \ \  \\ \  \ \  \  ___       \ \  \  __\ \   __  \ \  \\|__| \  \ \  \_|/__   ", 0
gameTitles5	BYTE "   \ \  \ \  \       \ \  \    \ \  \ \  \ \  \ /  /_/__\ \  \ \  \\ \  \ \  \|\  \       \ \  \|\  \ \  \ \  \ \  \    \ \  \ \  \_|\ \  ", 0
gameTitles6	BYTE "    \ \__\ \__\       \ \__\    \ \__\ \__\ \__\\________\ \__\ \__\\ \__\ \_______\       \ \_______\ \__\ \__\ \__\    \ \__\ \_______\ ", 0
gameTitles7	BYTE "     \|__|\|__|        \|__|     \|__|\|__|\|__|\|_______|\|__|\|__| \|__|\|_______|        \|_______|\|__|\|__|\|__|     \|__|\|_______| ", 0

menuInfos1 BYTE "PRESS 'SPACE' TO START",0
menuInfos2 BYTE "PRESS 'ESC' TO QUIT",0

posS BYTE "POS:", 0
mapS BYTE "MAP:", 0
angS BYTE "ANG:", 0
dirS BYTE "DIR:", 0
fshS BYTE "FSH:", 0
nigS BYTE "NIG:", 0
hudS BYTE "HUD:", 0
hud0S BYTE     " HUD: 0   ", 0
blankHUDS BYTE "          ", 0
blankS BYTE "                 ", 0
lastMPos COORD <?,?>
mapSize COORD <?,?>

consoleTitle BYTE "MAZING SIMULATOR",0
outputHandle DWORD ?
cursorInfo CONSOLE_CURSOR_INFO <>
bytesWritten DWORD 0
cursorPos COORD <0,0>
wall BYTE "# "
floor BYTE ". "
.code


InitDraw PROC USES eax

	invoke GetSTDHandle, STD_OUTPUT_HANDLE
	mov outputHandle, eax

	mov cursorInfo.dwSize, 1
	mov cursorInfo.bVisible, FALSE
	invoke SetConsoleCursorInfo, outputHandle, ADDR cursorInfo

	invoke SetConsoleTitle, ADDR consoleTitle
	
	ret
InitDraw ENDP

DrawHUD PROC USES eax edx ebx ecx, 
	map:BYTE,
	pPos:COORD,
	mPos:COORD,
	pAngle:WORD,
	moveDir:COORD,
	fishEyeMode:BYTE,
	nightMode:BYTE,
	HUDMode:BYTE

	invoke getMapSize, map, OFFSET mapSize
	mov ax, mapSize.x
	dec ax
	mov bx, 2 
	mul bx
	mov bx, ax

	.IF HUDMode == "0"
		mov ax, 0
		mov cursorPos.x, ax
	    mov cursorPos.y, ax

		INVOKE WriteConsoleOutputCharacter,
			outputHandle,		; console output handle
			OFFSET hud0s,		; pointer to the top box line
			10,					; size of map width
			cursorPos,			; coordinates of first char
			OFFSET bytesWritten	; output count

		mov ax, 0
		mov cursorPos.x, ax
		mov ax, 1
	    mov cursorPos.y, ax
		INVOKE WriteConsoleOutputCharacter,
			outputHandle,		; console output handle
			OFFSET blankHUDS,	; pointer to the top box line
			10,					; size of map width
			cursorPos,			; coordinates of first char
			OFFSET bytesWritten	; output count
		ret
	.ENDIF

	mov ecx, 7
Draw_Blank:
	push ecx
	mov dl, bl
	mov dh, 7
	sub dh, cl
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET blankS,	; pointer to the top box line
		16,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count
	pop ecx
	loop Draw_Blank
	

	mov dl, 1
	add dl, bl
	mov dh, 0
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET posS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count

	mov dl, 6
	add dl, bl
	mov dh, 0
	call Gotoxy
	movzx eax, pPos.x
	call WriteInt

	mov dl, 11
	add dl, bl
	mov dh, 0
	call Gotoxy
	movzx eax, pPos.y
	call WriteInt

	mov dl, 1
	add dl, bl
	mov dh, 1
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET mapS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count


	mov dl, 6
	add dl, bl
	mov dh, 1
	call Gotoxy
	mov eax, 0
	mov ax, mPos.x
	call writeint

	mov dl, 11
	add dl, bl
	mov dh, 1
	call Gotoxy
	mov ax, mPos.y
	call writeint

	mov dl, 1
	add dl, bl
	mov dh, 2
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET angS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count


	mov dl, 6
	add dl, bl
	mov dh, 2
	call Gotoxy
	movzx eax, pAngle
	call WriteInt
	
	mov dl, 1
	add dl, bl
	mov dh, 3
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET dirS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count
	
	mov dl, 6
	add dl, bl
	mov dh, 3
	call Gotoxy
	movsx eax, moveDir.x
	call WriteInt

	mov dl, 11
	add dl, bl
	mov dh, 3
	call Gotoxy
	movsx eax, moveDir.y
	call WriteInt


	mov dl, 1
	add dl, bl
	mov dh, 4
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET fshS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count
	

	mov dl, 6
	add dl, bl
	mov dh, 4
	call Gotoxy
	mov al, fishEyeMode
	call WriteChar


	mov dl, 1
	add dl, bl
	mov dh, 5
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET nigS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count

	mov dl, 6
	add dl, bl
	mov dh, 5
	call Gotoxy
	mov al, nightMode
	call WriteChar

	mov dl, 1
	add dl, bl
	mov dh, 6
	movzx ax, dl
	mov cursorPos.x, ax
	movzx ax, dh
	mov cursorPos.y, ax

	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET hudS,	; pointer to the top box line
		4,					; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count

	mov dl, 6
	add dl, bl
	mov dh, 6
	call Gotoxy
	mov al, HUDMode
	call WriteChar
	ret
DrawHUD ENDP

DrawPlayerOnMiniMap PROC USES eax edx esi,
	mPos:COORD,
	offsetX:BYTE,
	offsetY:BYTE,
	HUDMode:BYTE

	cmp HUDMode, "0"
	je E

	mov dl, BYTE PTR mPos.x
	shl dl, 1
	add dl, offsetX
	mov dh, BYTE PTR mPos.y
	add dh, offsetY
	call Gotoxy
	mov al, '@'
	call WriteChar
	mov ax, mPos.x
	mov lastMPos.x, ax
	mov ax, mPos.y
	mov lastMPos.y, ax

E:	ret
DrawPlayerOnMiniMap ENDP

DrawTitle PROC USES eax edx ecx
	LOCAL ith:BYTE
	mov ecx, 20
	mov al, 30
	mov ah, 0
	mov ith, 0
Draw:
	call Clrscr
	mov ah, ith
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles1
	call writeString 
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles2
	call writeString 
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles3
	call writeString
	jmp Mid2
Mid1:
	jmp Draw
Mid2:
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles4
	call writeString 
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles5
	call writeString 
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles6
	call writeString 
	mov dl, al
	mov dh, ah
	inc ah
	call Gotoxy
	mov edx, OFFSET gameTitles7
	call writeString
	push eax
	mov  eax, 100d;
	call Delay
	pop eax
	inc ith
	loop Mid1
	
	ret
DrawTitle ENDP

DrawMenuInfo PROC
	mov cursorPos.x, 90
	mov cursorPos.y, 35
	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET menuInfos1,	; pointer to the top box line
		22,				; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count
	inc cursorPos.y
	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		OFFSET menuInfos2,	; pointer to the top box line
		19,				; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count

	ret
DrawMenuInfo ENDP

DrawScreen PROC USES eax ecx esi ebx,
	pFOV:BYTE,
	maxWallHeight:BYTE,
	screenBuffer:PTR BYTE

	mov esi ,screenBuffer
	mov cursorPos.x, 0
	mov cursorPos.y, 0
	movzx ecx, maxWallHeight
	mov al, pFOV
	mov bl, 2
	mul bl
	mov pFOV, al

L1:
	push ecx
	INVOKE WriteConsoleOutputCharacter,
		outputHandle,		; console output handle
		esi,			; pointer to the top box line
		pFOV,				; size of map width
		cursorPos,			; coordinates of first char
		OFFSET bytesWritten	; output count
	pop ecx
	inc cursorPos.y
	movzx eax, pFOV
	add esi, eax

	loop L1
	ret
DrawScreen ENDP

END