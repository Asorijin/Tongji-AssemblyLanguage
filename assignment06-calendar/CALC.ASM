	ifndef	??version
?debug	macro
	endm
	endif
	?debug	S "calc.c"
_TEXT	segment	byte public 'CODE'
DGROUP	group	_DATA,_BSS
	assume	cs:_TEXT,ds:DGROUP,ss:DGROUP
_TEXT	ends
_DATA	segment word public 'DATA'
d@	label	byte
d@w	label	word
_DATA	ends
_BSS	segment word public 'BSS'
b@	label	byte
b@w	label	word
	?debug	C E9C013855D0663616C632E63
	?debug	C E96603855D15633A5C74635C696E636C7564655C737464696F2E68
	?debug	C E96603855D16633A5C74635C696E636C7564655C7374646172672E+
	?debug	C 68
_BSS	ends
_DATA	segment word public 'DATA'
_months	label	word
	dw	DGROUP:DGROUP:s@
	dw	DGROUP:DGROUP:s@+8
	dw	DGROUP:DGROUP:s@+17
	dw	DGROUP:DGROUP:s@+23
	dw	DGROUP:DGROUP:s@+29
	dw	DGROUP:DGROUP:s@+33
	dw	DGROUP:DGROUP:s@+38
	dw	DGROUP:DGROUP:s@+43
	dw	DGROUP:DGROUP:s@+50
	dw	DGROUP:DGROUP:s@+60
	dw	DGROUP:DGROUP:s@+68
	dw	DGROUP:DGROUP:s@+77
_mdays	label	word
	dw	31
	dw	28
	dw	31
	dw	30
	dw	31
	dw	30
	dw	31
	dw	31
	dw	30
	dw	31
	dw	30
	dw	31
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 10
_is_leap	proc	near
	push	bp
	mov	bp,sp
	push	si
	mov	si,word ptr [bp+4]
;	?debug	L 12
	mov	ax,si
	mov	bx,4
	cwd	
	idiv	bx
	or	dx,dx
	jne	@5
	mov	ax,si
	mov	bx,100
	cwd	
	idiv	bx
	or	dx,dx
	jne	@4
@5:
	mov	ax,si
	mov	bx,400
	cwd	
	idiv	bx
	or	dx,dx
	jne	@3
@4:
	mov	ax,1
	jmp	short @2
@3:
	xor	ax,ax
@2:
	jmp	short @1
@1:
;	?debug	L 13
	pop	si
	pop	bp
	ret	
_is_leap	endp
;	?debug	L 15
_days_in_month	proc	near
	push	bp
	mov	bp,sp
;	?debug	L 17
	cmp	word ptr [bp+6],2
	jne	@7
	push	word ptr [bp+4]
	call	near ptr _is_leap
	pop	cx
	or	ax,ax
	je	@7
;	?debug	L 18
	mov	ax,29
	jmp	short @6
@7:
;	?debug	L 19
	mov	bx,word ptr [bp+6]
	dec	bx
	shl	bx,1
	mov	ax,word ptr DGROUP:_mdays[bx]
	jmp	short @6
@6:
;	?debug	L 20
	pop	bp
	ret	
_days_in_month	endp
;	?debug	L 22
_first_weekday	proc	near
	push	bp
	mov	bp,sp
	push	si
	push	di
;	?debug	L 24
	xor	di,di
;	?debug	L 28
	mov	si,1900
	jmp	short @12
@11:
;	?debug	L 29
	push	si
	call	near ptr _is_leap
	pop	cx
	inc	ax
	add	di,ax
@10:
	inc	si
@12:
	cmp	si,word ptr [bp+4]
	jl	@11
@9:
;	?debug	L 30
	mov	si,1
	jmp	short @16
@15:
;	?debug	L 31
	push	si
	push	word ptr [bp+4]
	call	near ptr _days_in_month
	pop	cx
	pop	cx
	add	di,ax
@14:
	inc	si
@16:
	cmp	si,word ptr [bp+6]
	jl	@15
@13:
;	?debug	L 32
	mov	ax,di
	inc	ax
	mov	bx,7
	cwd	
	idiv	bx
	mov	ax,dx
	jmp	short @8
@8:
;	?debug	L 33
	pop	di
	pop	si
	pop	bp
	ret	
_first_weekday	endp
_TEXT	ends
_DATA	segment word public 'DATA'
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 35
_main	proc	near
	push	bp
	mov	bp,sp
	sub	sp,10
	push	si
	push	di
;	?debug	L 39
	mov	ax,offset DGROUP:s@+86
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 40
	lea	ax,word ptr [bp-10]
	push	ax
	mov	ax,offset DGROUP:s@+118
	push	ax
	call	near ptr _scanf
	pop	cx
	pop	cx
;	?debug	L 41
	mov	ax,offset DGROUP:s@+121
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 42
	lea	ax,word ptr [bp-8]
	push	ax
	mov	ax,offset DGROUP:s@+149
	push	ax
	call	near ptr _scanf
	pop	cx
	pop	cx
;	?debug	L 44
	cmp	word ptr [bp-10],1900
	jl	@19
	cmp	word ptr [bp-10],2099
	jg	@19
	cmp	word ptr [bp-8],1
	jl	@19
	cmp	word ptr [bp-8],12
	jle	@18
@19:
;	?debug	L 45
	mov	ax,offset DGROUP:s@+152
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 46
	mov	ax,1
	jmp	@17
@18:
;	?debug	L 49
	push	word ptr [bp-8]
	push	word ptr [bp-10]
	call	near ptr _first_weekday
	pop	cx
	pop	cx
	mov	word ptr [bp-6],ax
;	?debug	L 50
	push	word ptr [bp-8]
	push	word ptr [bp-10]
	call	near ptr _days_in_month
	pop	cx
	pop	cx
	mov	word ptr [bp-4],ax
;	?debug	L 52
	mov	bx,word ptr [bp-8]
	dec	bx
	shl	bx,1
	push	word ptr DGROUP:_months[bx]
	push	word ptr [bp-10]
	mov	ax,offset DGROUP:s@+166
	push	ax
	call	near ptr _printf
	add	sp,6
;	?debug	L 53
	mov	ax,offset DGROUP:s@+175
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 55
	mov	word ptr [bp-2],0
	jmp	short @23
@22:
;	?debug	L 56
	mov	ax,offset DGROUP:s@+197
	push	ax
	call	near ptr _printf
	pop	cx
@21:
	inc	word ptr [bp-2]
@23:
	mov	ax,word ptr [bp-2]
	cmp	ax,word ptr [bp-6]
	jl	@22
@20:
;	?debug	L 58
	mov	di,word ptr [bp-6]
;	?debug	L 59
	mov	si,1
	jmp	short @27
@26:
;	?debug	L 60
	push	si
	mov	ax,offset DGROUP:s@+201
	push	ax
	call	near ptr _printf
	pop	cx
	pop	cx
;	?debug	L 61
	inc	di
	mov	ax,di
	cmp	ax,7
	jne	@28
;	?debug	L 62
	mov	ax,offset DGROUP:s@+206
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 63
	xor	di,di
@28:
@25:
	inc	si
@27:
	cmp	si,word ptr [bp-4]
	jle	@26
@24:
;	?debug	L 66
	or	di,di
	je	@29
;	?debug	L 67
	mov	ax,offset DGROUP:s@+208
	push	ax
	call	near ptr _printf
	pop	cx
@29:
;	?debug	L 69
	xor	ax,ax
	jmp	short @17
@17:
;	?debug	L 70
	pop	di
	pop	si
	mov	sp,bp
	pop	bp
	ret	
_main	endp
_TEXT	ends
	?debug	C E9
_DATA	segment word public 'DATA'
s@	label	byte
	db	74
	db	97
	db	110
	db	117
	db	97
	db	114
	db	121
	db	0
	db	70
	db	101
	db	98
	db	114
	db	117
	db	97
	db	114
	db	121
	db	0
	db	77
	db	97
	db	114
	db	99
	db	104
	db	0
	db	65
	db	112
	db	114
	db	105
	db	108
	db	0
	db	77
	db	97
	db	121
	db	0
	db	74
	db	117
	db	110
	db	101
	db	0
	db	74
	db	117
	db	108
	db	121
	db	0
	db	65
	db	117
	db	103
	db	117
	db	115
	db	116
	db	0
	db	83
	db	101
	db	112
	db	116
	db	101
	db	109
	db	98
	db	101
	db	114
	db	0
	db	79
	db	99
	db	116
	db	111
	db	98
	db	101
	db	114
	db	0
	db	78
	db	111
	db	118
	db	101
	db	109
	db	98
	db	101
	db	114
	db	0
	db	68
	db	101
	db	99
	db	101
	db	109
	db	98
	db	101
	db	114
	db	0
	db	80
	db	108
	db	101
	db	97
	db	115
	db	101
	db	32
	db	105
	db	110
	db	112
	db	117
	db	116
	db	32
	db	121
	db	101
	db	97
	db	114
	db	32
	db	40
	db	49
	db	57
	db	48
	db	48
	db	45
	db	50
	db	48
	db	57
	db	57
	db	41
	db	58
	db	32
	db	0
	db	37
	db	100
	db	0
	db	80
	db	108
	db	101
	db	97
	db	115
	db	101
	db	32
	db	105
	db	110
	db	112
	db	117
	db	116
	db	32
	db	109
	db	111
	db	110
	db	116
	db	104
	db	32
	db	40
	db	49
	db	45
	db	49
	db	50
	db	41
	db	58
	db	32
	db	0
	db	37
	db	100
	db	0
	db	73
	db	110
	db	112
	db	117
	db	116
	db	32
	db	101
	db	114
	db	114
	db	111
	db	114
	db	33
	db	10
	db	0
	db	10
	db	37
	db	100
	db	32
	db	32
	db	37
	db	115
	db	10
	db	0
	db	83
	db	117
	db	32
	db	77
	db	111
	db	32
	db	84
	db	117
	db	32
	db	87
	db	101
	db	32
	db	84
	db	104
	db	32
	db	70
	db	114
	db	32
	db	83
	db	97
	db	10
	db	0
	db	32
	db	32
	db	32
	db	0
	db	37
	db	50
	db	100
	db	32
	db	0
	db	10
	db	0
	db	10
	db	0
_DATA	ends
_TEXT	segment	byte public 'CODE'
	extrn	_printf:near
	extrn	_scanf:near
_TEXT	ends
	public	_first_weekday
	public	_days_in_month
	public	_is_leap
	public	_months
	public	_mdays
	public	_main
	end
