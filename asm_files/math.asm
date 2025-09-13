include Irvine32.inc

.data 


.code

; Caculate degree to radian. Store in ST(0)
D2R PROC USES eax, degree:WORD
	LOCAL tmp:WORD

	fild degree
	mov tmp, 360
	fild tmp
	fdivp
	fldpi
	mov tmp, 2
	fild tmp
	fmulp
	fmulp

	ret
D2R ENDP

; Calculate the third side length of (a,b)
GetPyth PROC, a:REAL4, b:REAL4 
	fld a
	fmul ST(0), ST(0)
	fld b
	fmul ST(0), ST(0)
	fadd
	fsqrt
	ret
GetPyth ENDP

; Calculate the distance between (x1,y1) and (x2,y2)
GetDistance PROC, x1:REAL4, y1:REAL4, x2:REAL4, y2:REAL4
	fld x1
	fld x2
	fsub
	fmul ST(0), ST(0)
	fld y1
	fld y2
	fsub
	fmul ST(0), ST(0)
	fadd
	fsqrt
	
	ret
GetDistance ENDP

; Normalize vector(a,b) into (u,v) and u = ST(0), v = ST(1)
GetNormalize PROC, a:REAL4, b:REAL4
	Local cc:REAL4
	invoke GetPyth, a, b
	fstp cc
	fld b		;ST(0) = b
	fdiv cc		;ST(0) = v
	fld a		;ST(0) = a, ST(1) = v
	fdiv cc		;ST(0) = u, ST(1) = v
	ret
GetNormalize ENDP


; get dir by angle. return by (x,y)
GetMoveDir PROC USES esi eax ebx,
	angle:WORD,
    dir:PTR COORD

	mov esi, dir

	mov ax, 1
	.IF(angle == 90 || angle == 270)
	    mov ax, 0
	.ENDIF
	.IF(angle > 90 && angle < 270)
	    mov ax, -1
	.ENDIF

	.IF(angle < 180)
	    mov bx, 1
	.ENDIF
	.IF(angle > 180)
		mov bx, -1
	.ENDIF
	.IF(angle == 0 || angle == 360 || angle == 180)
	    mov bx, 0
	.ENDIF

	mov [esi], ax
	mov [esi+SIZEOF WORD], bx
	ret		
GetMoveDir ENDP

END