	ifndef	??version
?debug	macro
	endm
	endif
	?debug	S "mul9c.c"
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
	?debug	C E90012855D076D756C39632E63
	?debug	C E96603855D15633A5C74635C696E636C7564655C737464696F2E68
	?debug	C E96603855D16633A5C74635C696E636C7564655C7374646172672E+
	?debug	C 68
_BSS	ends
_DATA	segment word public 'DATA'
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 3
_main	proc	near
	push	bp
	mov	bp,sp
	sub	sp,2
	push	si
	push	di
;	?debug	L 7
	mov	ax,offset DGROUP:s@
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 8
	mov	si,9
	jmp	short @5
@4:
;	?debug	L 9
	mov	di,1
	jmp	short @9
@8:
;	?debug	L 10
	mov	ax,si
	mul	di
	mov	word ptr [bp-2],ax
;	?debug	L 11
	push	word ptr [bp-2]
	push	di
	push	si
	mov	ax,offset DGROUP:s@+18
	push	ax
	call	near ptr _printf
	add	sp,8
;	?debug	L 12
	cmp	word ptr [bp-2],10
	jge	@10
;	?debug	L 13
	mov	ax,offset DGROUP:s@+27
	push	ax
	call	near ptr _printf
	pop	cx
	jmp	short @11
@10:
;	?debug	L 15
	mov	ax,offset DGROUP:s@+31
	push	ax
	call	near ptr _printf
	pop	cx
@11:
@7:
	inc	di
@9:
	cmp	di,si
	jle	@8
@6:
;	?debug	L 17
	mov	ax,offset DGROUP:s@+34
	push	ax
	call	near ptr _printf
	pop	cx
@3:
	dec	si
@5:
	cmp	si,1
	jge	@4
@2:
;	?debug	L 19
	xor	ax,ax
	jmp	short @1
@1:
;	?debug	L 20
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
	db	84
	db	104
	db	101
	db	32
	db	57
	db	109
	db	117
	db	108
	db	57
	db	32
	db	116
	db	97
	db	98
	db	108
	db	101
	db	58
	db	10
	db	0
	db	37
	db	100
	db	42
	db	37
	db	100
	db	61
	db	37
	db	100
	db	0
	db	32
	db	32
	db	32
	db	0
	db	32
	db	32
	db	0
	db	10
	db	0
_DATA	ends
_TEXT	segment	byte public 'CODE'
	extrn	_printf:near
_TEXT	ends
	public	_main
	end
