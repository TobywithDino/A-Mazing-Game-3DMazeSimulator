include Irvine32.inc

.data 

map0Size COORD <21,20>
map0 BYTE "11111111111111111111N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "10000000000000000001N"
	 BYTE "11111111111111111111Z",0
.code

; get the address of MAP at (x,y). Stored in ESI.
GetMapXY PROC USES eax ebx, 
	map:BYTE,
	X:WORD,
	Y:WORD

	.IF map == 0
		mov esi, OFFSET map0
		mov bx, map0Size.x
		jmp Get
	.ENDIF
	.IF map == 1
		;mov esi, OFFSET map1
		;mov bx, map1Size.x
		jmp Get
	.ENDIF
	.IF map == 2
		;mov esi, OFFSET map2
		;mov bx, map2Size.x
		jmp Get
	.ENDIF
	jmp NoMap
Get:
	mov ax, Y			
	mul bx					; ax = Y * (map0Size.x+1)
	add ax, X				; ax += x
	movzx eax, ax			
	add esi, eax			; store value into esi
	jmp E
NoMap:
	mov esi, OFFSET map0
E:  ret
GetMapXY ENDP

GetMapSize PROC USES esi eax,
	map:BYTE,
	mapSize:PTR COORD

	mov esi, mapSize

	.IF map == 0
		mov ax, map0Size.x
		mov WORD PTR [esi], ax
		mov ax, map0Size.y
		mov WORD PTR [esi + SIZEOF WORD], ax
		jmp E
	.ENDIF

	.IF map == 1
		;mov ax, map1Size.x
		;mov WORD PTR [esi], ax
		;mov ax, map1Size.y
		;mov WORD PTR [esi + SIZEOF WORD], ax
		jmp E
	.ENDIF

	.IF map == 2
		;mov ax, map2Size.x
		;mov WORD PTR [esi], ax
		;mov ax, map2Size.y
		;mov WORD PTR [esi + SIZEOF WORD], ax
		jmp E
	.ENDIF
E:	ret
GetMapSize ENDP

; get map coord from world coord, store in mPos
World2Map PROC USES ebx esi,
	pPos:COORD,
	mPos:PTR COORD

	mov bx, 32d ;set divisor
	mov esi, mPos
	; get map x
	mov dx, 0
	mov ax, pPos.x
	div bx
	mov [esi], ax

	; get map y
	mov dx, 0
	mov ax, pPos.y
	div bx
	mov [esi+SIZEOF WORD], ax

	ret
World2Map ENDP

SetMapAtXY PROC USES eax ebx esi ecx,
	x:WORD,
	y:WORD

	mov esi, OFFSET map0
	movzx eax, x
	add esi, eax
	movzx eax, y
	mov ecx, eax
	movzx eax, map0Size.x
L1:
	add esi, eax
	loop L1

	.IF BYTE PTR [esi] == "0"
		mov BYTE PTR [esi], "1"
		jmp E
	.ENDIF
	.IF BYTE PTR [esi] == "1"
		mov BYTE PTR [esi], "0"
		jmp E
	.ENDIF



E:
	ret
SetMapAtXY ENDP 


END