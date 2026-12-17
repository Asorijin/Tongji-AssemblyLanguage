	ifndef	??version
?debug	macro
	endm
	endif
	?debug	S "ascii.c"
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
	?debug	C E9C610855D0761736369692E63
	?debug	C E96603855D15633A5C74635C696E636C7564655C737464696F2E68
	?debug	C E96603855D16633A5C74635C696E636C7564655C7374646172672E+
	?debug	C 68
_BSS	ends
_TEXT	segment	byte public 'CODE'
;	?debug	L 3
_main	proc	near
	push	bp
	mov	bp,sp
	sub	sp,2
	push	si
	push	di
;	?debug	L 6
	mov	byte ptr [bp-1],97
;	?debug	L 8
	xor	si,si
	jmp	@5
@4:
;	?debug	L 9
	xor	di,di
	jmp	short @9
@8:
;	?debug	L 10
	inc	word ptr DGROUP:__streams+16
	jge	@11
	mov	al,byte ptr [bp-1]
	inc	word ptr DGROUP:__streams+26
	mov	bx,word ptr DGROUP:__streams+26
	mov	byte ptr [bx-1],al
	mov	ah,0
	jmp	short @10
@11:
	mov	ax,offset DGROUP:__streams+16
	push	ax
	push	word ptr [bp-1]
	call	near ptr __fputc
	pop	cx
	pop	cx
@10:
;	?debug	L 11
	inc	word ptr DGROUP:__streams+16
	jge	@13
	mov	al,32
	inc	word ptr DGROUP:__streams+26
	mov	bx,word ptr DGROUP:__streams+26
	mov	byte ptr [bx-1],al
	mov	ah,0
	jmp	short @12
@13:
	mov	ax,offset DGROUP:__streams+16
	push	ax
	mov	al,32
	push	ax
	call	near ptr __fputc
	pop	cx
	pop	cx
@12:
;	?debug	L 12
	inc	byte ptr [bp-1]
@7:
	inc	di
@9:
	cmp	di,13
	jl	@8
@6:
;	?debug	L 14
	inc	word ptr DGROUP:__streams+16
	jge	@15
	mov	al,10
	inc	word ptr DGROUP:__streams+26
	mov	bx,word ptr DGROUP:__streams+26
	mov	byte ptr [bx-1],al
	mov	ah,0
	jmp	short @14
@15:
	mov	ax,offset DGROUP:__streams+16
	push	ax
	mov	al,10
	push	ax
	call	near ptr __fputc
	pop	cx
	pop	cx
@14:
@3:
	inc	si
@5:
	cmp	si,2
	jge	@16
	jmp	@4
@16:
@2:
;	?debug	L 16
	xor	ax,ax
	jmp	short @1
@1:
;	?debug	L 17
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
_DATA	ends
	extrn	__streams:word
_TEXT	segment	byte public 'CODE'
	extrn	__fputc:near
_TEXT	ends
	public	_main
	end
