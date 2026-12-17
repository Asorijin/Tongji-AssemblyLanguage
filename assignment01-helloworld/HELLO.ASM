;-----------------------------------------------------------
; HELLO.ASM
; Traditional MASM/LINK example: print "Hello, World!"
; Assembler: MASM 5.0     Linker: LINK 3.60 (DOS, 16-bit)
;-----------------------------------------------------------
DATA    SEGMENT
        MSG DB 'Hello, World!',0DH,0AH,'$'   ; '$'-terminated string
DATA    ENDS

STACK   SEGMENT STACK
        DB 256 DUP(0)                       ; 256-byte stack
STACK   ENDS

CODE    SEGMENT
        ASSUME CS:CODE, DS:DATA, SS:STACK
START:
        MOV AX, DATA        ; segment address of DATA
        MOV DS, AX          ; DS <- DATA
        MOV AH, 09H         ; DOS function 09h: display string
        MOV DX, OFFSET MSG  ; DS:DX -> message
        INT 21H             ; call DOS
        MOV AX, 4C00H       ; DOS function 4Ch: terminate, return code 0
        INT 21H
CODE    ENDS
        END START
