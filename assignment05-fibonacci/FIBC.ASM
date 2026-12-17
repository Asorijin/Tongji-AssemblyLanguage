	ifndef	??version
?debug	macro
	endm
	endif
	?debug	S "fibc.c"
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
	?debug	C E9A812855D06666962632E63
	?debug	C E96603855D15633A5C74635C696E636C7564655C737464696F2E68
	?debug	C E96603855D16633A5C74635C696E636C7564655C7374646172672E+
	?debug	C 68
_BSS	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 7
_fib	proc	near
	push	bp
	mov	bp,sp
	sub	sp,4
	push	si
	push	di
	mov	si,word ptr [bp+4]
;	?debug	L 11
	cmp	si,1
	jg	@2
	jmp	@1
@2:
;	?debug	L 13
	cmp	byte ptr DGROUP:_flag[si],0
	je	@3
	jmp	@1
@3:
;	?debug	L 16
	mov	ax,si
	dec	ax
	push	ax
	call	near ptr _fib
	pop	cx
;	?debug	L 17
	mov	ax,si
	add	ax,-2
	push	ax
	call	near ptr _fib
	pop	cx
;	?debug	L 19
	mov	word ptr [bp-2],0
;	?debug	L 20
	xor	di,di
	jmp	short @7
@6:
;	?debug	L 21
	mov	ax,si
	dec	ax
	mov	dx,24
	mul	dx
	mov	bx,ax
	add	bx,di
	mov	al,byte ptr DGROUP:_res[bx]
	mov	ah,0
	push	ax
	mov	ax,si
	add	ax,-2
	mov	dx,24
	mul	dx
	mov	bx,ax
	add	bx,di
	mov	al,byte ptr DGROUP:_res[bx]
	mov	ah,0
	pop	dx
	add	dx,ax
	add	dx,word ptr [bp-2]
	mov	word ptr [bp-4],dx
;	?debug	L 22
	mov	ax,word ptr [bp-4]
	mov	bx,10
	cwd	
	idiv	bx
	mov	ax,si
	mov	bx,24
	push	dx
	mul	bx
	mov	bx,ax
	add	bx,di
	pop	ax
	mov	byte ptr DGROUP:_res[bx],al
;	?debug	L 23
	mov	ax,word ptr [bp-4]
	mov	bx,10
	cwd	
	idiv	bx
	mov	word ptr [bp-2],ax
@5:
	inc	di
@7:
	cmp	di,24
	jl	@6
@4:
;	?debug	L 25
	mov	byte ptr DGROUP:_flag[si],1
@1:
;	?debug	L 26
	pop	di
	pop	si
	mov	sp,bp
	pop	bp
	ret	
_fib	endp
_TEXT	ends
_DATA	segment word public 'DATA'
_DATA	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 28
_main	proc	near
	push	bp
	mov	bp,sp
	sub	sp,2
	push	si
;	?debug	L 32
	mov	byte ptr DGROUP:_res+24,1
;	?debug	L 33
	mov	byte ptr DGROUP:_flag,1
;	?debug	L 34
	mov	byte ptr DGROUP:_flag+1,1
;	?debug	L 36
	mov	ax,offset DGROUP:s@
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 37
	lea	ax,word ptr [bp-2]
	push	ax
	mov	ax,offset DGROUP:s@+25
	push	ax
	call	near ptr _scanf
	pop	cx
	pop	cx
;	?debug	L 38
	cmp	word ptr [bp-2],1
	jl	@10
	cmp	word ptr [bp-2],100
	jle	@9
@10:
;	?debug	L 39
	mov	ax,offset DGROUP:s@+28
	push	ax
	call	near ptr _printf
	pop	cx
;	?debug	L 40
	mov	ax,1
	jmp	@8
@9:
;	?debug	L 43
	push	word ptr [bp-2]
	call	near ptr _fib
	pop	cx
;	?debug	L 45
	mov	si,23
	jmp	short @11
@13:
;	?debug	L 47
	dec	si
@11:
;	?debug	L 46
	or	si,si
	jle	@14
	mov	ax,word ptr [bp-2]
	mov	dx,24
	mul	dx
	mov	bx,ax
	add	bx,si
	cmp	byte ptr DGROUP:_res[bx],0
	je	@13
@14:
@12:
	jmp	short @18
@17:
;	?debug	L 49
	inc	word ptr DGROUP:__streams+16
	jge	@20
	mov	ax,word ptr [bp-2]
	mov	dx,24
	mul	dx
	mov	bx,ax
	add	bx,si
	mov	al,byte ptr DGROUP:_res[bx]
	add	al,48
	inc	word ptr DGROUP:__streams+26
	mov	bx,word ptr DGROUP:__streams+26
	mov	byte ptr [bx-1],al
	mov	ah,0
	jmp	short @19
@20:
	mov	ax,offset DGROUP:__streams+16
	push	ax
	mov	ax,word ptr [bp-2]
	mov	dx,24
	mul	dx
	mov	bx,ax
	add	bx,si
	mov	al,byte ptr DGROUP:_res[bx]
	add	al,48
	push	ax
	call	near ptr __fputc
	pop	cx
	pop	cx
@19:
@16:
;	?debug	L 48
	dec	si
@18:
	or	si,si
	jge	@17
@15:
;	?debug	L 50
	inc	word ptr DGROUP:__streams+16
	jge	@22
	mov	al,10
	inc	word ptr DGROUP:__streams+26
	mov	bx,word ptr DGROUP:__streams+26
	mov	byte ptr [bx-1],al
	mov	ah,0
	jmp	short @21
@22:
	mov	ax,offset DGROUP:__streams+16
	push	ax
	mov	al,10
	push	ax
	call	near ptr __fputc
	pop	cx
	pop	cx
@21:
;	?debug	L 51
	xor	ax,ax
	jmp	short @8
@8:
;	?debug	L 52
	pop	si
	mov	sp,bp
	pop	bp
	ret	
_main	endp
_TEXT	ends
_BSS	segment word public 'BSS'
_flag	label	byte
	db	101 dup (?)
_res	label	byte
	db	2424 dup (?)
_BSS	ends
	?debug	C E9
_DATA	segment word public 'DATA'
s@	label	byte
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
	db	110
	db	32
	db	40
	db	49
	db	45
	db	49
	db	48
	db	48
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
_DATA	ends
	extrn	__streams:word
_TEXT	segment	byte public 'CODE'
	extrn	_printf:near
	extrn	__fputc:near
	extrn	_scanf:near
_TEXT	ends
	public	_main
	public	_res
	public	_flag
	public	_fib
	end
