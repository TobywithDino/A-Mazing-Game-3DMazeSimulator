include Irvine32.inc

InitUpdate PROTO
GetPlayerInput_FromBuffer PROTO
GetPlayerInput_ReadChar PROTO
GetPlayerInput_ReadKey PROTO
CheckGameStart PROTO, state:PTR BYTE, mPos:COORD, startPos:PTR COORD
CheckSettingStart PROTO, state:PTR BYTE
CheckGameOver PROTO, state:PTR BYTE

UpdateMap PROTO, map:PTR BYTE
UpdatePlayer PROTO, fpPos:PTR fCOORD, pPos:PTR COORD, pMovS:REAL4, pAngle:PTR WORD, pRotS:REAL4, pMoveDir:PTR COORD, mPos:PTR COORD, map:BYTE
CastRays PROTO, pFOV:BYTE, pAngle:WORD, pPos:COORD, mPos:COORD, maxWallHeight:WORD, screenBuffer:PTR BYTE, fishEyeMode:BYTE, nightMode:BYTE
UpdateWallBuffer PROTO, height:BYTE, offsetWallBuffer:BYTE, screenBuffer:PTR BYTE, maxHeight:BYTE, pFOV:BYTE, wallFace:BYTE
UpdateMapBuffer PROTO, screenBuffer:PTR BYTE, pFOV:BYTE, map:BYTE, x:WORD, y:WORD, HUDMode:BYTE
UpdateSetter PROTO, mPos:PTR COORD, map:BYTE
SetMode PROTO, fishEyeMode:PTR BYTE, nightMode:PTR BYTE, HUDMode:PTR BYTE

InitDraw PROTO
DrawScreen PROTO, pFOV:BYTE, maxWallHeight:BYTE, screenBuffer:PTR BYTE
DrawPlayerOnMiniMap PROTO, mPos:COORD, offsetX:BYTE, offsetY:BYTE, HUDMode:BYTE
DrawHUD PROTO, map:BYTE, pPos:COORD, mMpos:COORD, pAngle:WORD, moveDir:COORD, fishEyeMode: BYTE, nightMode:BYTE, HUDMode:BYTE
DrawTitle PROTO
DrawMenuInfo PROTO

.data 

fCOORD struct
	x REAL4 ?
	y REAL4 ?
fCOORD ends

; game state and map
state BYTE 0 ; MENU=0 GAME=1 SETTING=2 OVER=3
map BYTE 0	 ; Current Map = 0

; game mode
fishEyeMode BYTE "1"
nightMode BYTE "0"
HUDMode BYTE "1"

; player info
fpPos fCOORD <40.0, 40.0>
pPos COORD <?,?>
pAngle WORD 50
pMoveDir COORD <?,?>
pRotS REAL4 4.0
pMovS REAL4 3.0
mPos COORD <1,1>
startPos COORD <0,0>
; affect how screen sees
pFOV BYTE 100							; player field of view
maxWallHeight WORD 70					; max height for wall
screenBuffer BYTE 14000 dup (" ")			; create an array of screen buffer. Initialize for setting time
.code

DelayLoop PROC USES eax

	; delay 14 ms for 60 FPS
	; sould be 16 ms, but it seems less than 60 FPS.
	mov  eax, 14d;
	call Delay

	ret
DelayLoop ENDP

Update_Menu PROC
	;invoke UpdateMap, OFFSET map
	invoke CheckSettingStart, OFFSET state
	ret
Update_Menu ENDP

Draw_Menu PROC
	invoke DrawMenuInfo
	ret
Draw_Menu ENDP

Update_Game PROC
	invoke UpdatePlayer, OFFSET fpPos, OFFSET pPos, pMovS, OFFSET pAngle, pRotS, OFFSET pMoveDir, OFFSET mPos, map
	invoke CastRays, pFOV, pAngle, pPos, mPos, maxWallHeight, OFFSET screenBuffer, fishEyeMode, nightMode
	invoke UpdateMapBuffer, OFFSET screenBuffer, pFOV, map, 0, 0, HUDMode
	ret
Update_Game ENDP

Draw_Game PROC
	invoke DrawScreen, pFOV, BYTE PTR maxWallHeight, OFFSET screenBuffer
	invoke DrawPlayerOnMiniMap, mPos, 0, 0, HUDMode
	invoke DrawHUD, map, pPos, mPos, pAngle, pMoveDir, fishEyeMode, nightMode, HUDMode
	ret
Draw_Game ENDP

Update_Setting PROC
	invoke CheckGameStart, OFFSET state, mPos, OFFSET startPos
	.IF state == 2
		fild startPos.x
		fild startPos.y
		fstp fpPos.y
		fstp fpPos.x
	.ENDIF
	invoke UpdateMapBuffer, OFFSET screenBuffer, pFOV, map, 80, 28, 1
	invoke UpdateSetter, OFFSET mPos, map
	ret
Update_Setting ENDP

Draw_Setting PROC USES eax
	invoke DrawScreen, pFOV, BYTE PTR maxWallHeight, OFFSET screenBuffer
	invoke DrawPlayerOnMiniMap, mPos, 80, 28, HUDMode
	ret
Draw_Setting ENDP

Game_Loop PROC
	call InitUpdate
	call InitDraw
	call DrawTitle
State_Machine:
	call DelayLoop
	call GetPlayerInput_ReadKey
	;call GetPlayerInput_FromBuffer
	invoke SetMode, OFFSET fishEyeMode, OFFSET NightMode, OFFSET HUDMode
	invoke CheckGameOver, OFFSET state
	.IF state == 0
		jmp Menu
	.ENDIF
	.IF state == 1
		jmp Setting
	.ENDIF
	.IF state == 2
		jmp Game
	.ENDIF
	.IF state == 3
		jmp Over
	.ENDIF
	jmp Menu

Menu:
	call Update_Menu
	call Draw_Menu
	jmp State_Machine

Game:
	call Update_Game
	;call ShowFPUSTACK
	call Draw_Game
	jmp State_Machine

Setting:
	call Update_Setting
	call Draw_Setting
	jmp State_Machine

Over:
	call Clrscr
	ret
Game_Loop ENDP

END