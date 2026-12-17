	ifndef	??version
?debug	macro
	endm
	endif
	?debug	S "into.c"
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
	?debug	C E9DA14855D06696E746F2E63
	?debug	C E96603855D15633A5C74635C696E636C7564655C737464696F2E68
	?debug	C E96603855D16633A5C74635C696E636C7564655C7374646172672E+
	?debug	C 68
	?debug	C E96603855D13633A5C74635C696E636C7564655C646F732E68
_BSS	ends
_DATA	segment word public 'DATA'
_overflow_flag	label	word
	dw	0
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 9
_new_int4	proc	far
	push	ax
	push	bx
	push	cx
	push	dx
	push	es
	push	ds
	push	si
	push	di
	push	bp
	mov	bp,DGROUP
	mov	ds,bp
;	?debug	L 11
	mov	word ptr DGROUP:_overflow_flag,1
@1:
;	?debug	L 12
	pop	bp
	pop	di
	pop	si
	pop	ds
	pop	es
	pop	dx
	pop	cx
	pop	bx
	pop	ax
	iret	
_new_int4	endp
_TEXT	ends
_DATA	segment word public 'DATA'
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 16
_print_int4_vector	proc	near
	push	bp
	mov	bp,sp
	sub	sp,4
;	?debug	L 18
;	?debug	L 19
	mov	word ptr [bp-2],0
	mov	word ptr [bp-4],16
;	?debug	L 22
	les	bx,dword ptr [bp-4]
	push	word ptr es:[bx]
	les	bx,dword ptr [bp-4]
	push	word ptr es:[bx+2]
	push	word ptr [bp+4]
	mov	ax,offset DGROUP:s@
	push	ax
	call	near ptr _printf
	add	sp,8
@2:
;	?debug	L 23
	mov	sp,bp
	pop	bp
	ret	
_print_int4_vector	endp
_TEXT	ends
_DATA	segment word public 'DATA'
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 25
_main	proc	near
	push	bp
	mov	bp,sp
	sub	sp,10
;	?debug	L 27
	mov	word ptr [bp-10],32767
;	?debug	L 28
	mov	word ptr [bp-8],1
;	?debug	L 32
	mov	ax,offset DGROUP:s@+14
	push	ax
	call	near ptr _print_int4_vector
	pop	cx
;	?debug	L 37
	mov	word ptr DGROUP:_overflow_flag,0
;	?debug	L 38
 	mov	 ax, [bp-10]
;	?debug	L 39
 	add	 ax, [bp-8]
;	?debug	L 40
 	into	
;	?debug	L 41
 	mov	 [bp-6], ax
;	?debug	L 42
;	?debug	L 43
	push	word ptr [bp-6]
	push	word ptr DGROUP:_overflow_flag
	mov	ax,offset DGROUP:s@+35
	push	ax
	call	near ptr _printf
	add	sp,6
;	?debug	L 46
	mov	ax,4
	push	ax
	call	near ptr _getvect
	pop	cx
	mov	word ptr [bp-2],dx
	mov	word ptr [bp-4],ax
;	?debug	L 47
	push	cs
	mov	ax,offset _new_int4
	push	ax
	mov	ax,4
	push	ax
	call	near ptr _setvect
	add	sp,6
;	?debug	L 48
	mov	ax,offset DGROUP:s@+91
	push	ax
	call	near ptr _print_int4_vector
	pop	cx
;	?debug	L 50
	mov	word ptr DGROUP:_overflow_flag,0
;	?debug	L 51
 	mov	 ax, [bp-10]
;	?debug	L 52
 	add	 ax, [bp-8]
;	?debug	L 53
 	into	
;	?debug	L 54
 	mov	 [bp-6], ax
;	?debug	L 55
;	?debug	L 56
	push	word ptr [bp-6]
	push	word ptr DGROUP:_overflow_flag
	mov	ax,offset DGROUP:s@+119
	push	ax
	call	near ptr _printf
	add	sp,6
;	?debug	L 59
	push	word ptr [bp-2]
	push	word ptr [bp-4]
	mov	ax,4
	push	ax
	call	near ptr _setvect
	add	sp,6
;	?debug	L 60
	mov	ax,offset DGROUP:s@+177
	push	ax
	call	near ptr _print_int4_vector
	pop	cx
;	?debug	L 62
	xor	ax,ax
	jmp	short @3
@3:
;	?debug	L 63
	mov	sp,bp
	pop	bp
	ret	
_main	endp
_TEXT	ends
	?debug	C E9
_DATA	segment word public 'DATA'
s@	label	byte
	db	37
	db	115
	db	32
	db	37
	db	48
	db	52
	db	88
	db	58
	db	37
	db	48
	db	52
	db	88
	db	10
	db	0
	db	73
	db	78
	db	84
	db	32
	db	52
	db	32
	db	118
	db	101
	db	99
	db	116
	db	111
	db	114
	db	32
	db	98
	db	101
	db	102
	db	111
	db	114
	db	101
	db	58
	db	0
	db	68
	db	101
	db	102
	db	97
	db	117
	db	108
	db	116
	db	32
	db	104
	db	97
	db	110
	db	100
	db	108
	db	101
	db	114
	db	58
	db	32
	db	111
	db	118
	db	101
	db	114
	db	102
	db	108
	db	111
	db	119
	db	95
	db	102
	db	108
	db	97
	db	103
	db	61
	db	37
	db	100
	db	44
	db	32
	db	119
	db	114
	db	97
	db	112
	db	112
	db	101
	db	100
	db	32
	db	114
	db	101
	db	115
	db	117
	db	108
	db	116
	db	32
	db	99
	db	61
	db	37
	db	100
	db	10
	db	0
	db	73
	db	78
	db	84
	db	32
	db	52
	db	32
	db	118
	db	101
	db	99
	db	116
	db	111
	db	114
	db	32
	db	97
	db	102
	db	116
	db	101
	db	114
	db	32
	db	105
	db	110
	db	115
	db	116
	db	97
	db	108
	db	108
	db	58
	db	0
	db	78
	db	101
	db	119
	db	32
	db	73
	db	78
	db	84
	db	32
	db	52
	db	32
	db	104
	db	97
	db	110
	db	100
	db	108
	db	101
	db	114
	db	58
	db	32
	db	111
	db	118
	db	101
	db	114
	db	102
	db	108
	db	111
	db	119
	db	95
	db	102
	db	108
	db	97
	db	103
	db	61
	db	37
	db	100
	db	44
	db	32
	db	119
	db	114
	db	97
	db	112
	db	112
	db	101
	db	100
	db	32
	db	114
	db	101
	db	115
	db	117
	db	108
	db	116
	db	32
	db	99
	db	61
	db	37
	db	100
	db	10
	db	0
	db	73
	db	78
	db	84
	db	32
	db	52
	db	32
	db	118
	db	101
	db	99
	db	116
	db	111
	db	114
	db	32
	db	114
	db	101
	db	115
	db	116
	db	111
	db	114
	db	101
	db	100
	db	58
	db	0
_DATA	ends
_TEXT	segment	byte public 'CODE'
	extrn	_setvect:near
	extrn	_getvect:near
	extrn	_printf:near
_TEXT	ends
	public	_overflow_flag
	public	_main
	public	_new_int4
	public	_print_int4_vector
	end
