;-----------------------------------------------------------
; MACROS.INC - macros shared by all calendar modules
;-----------------------------------------------------------
SAVEREGS MACRO
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI
        PUSH DI
ENDM

RESTOREREGS MACRO
        POP DI
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
ENDM

NEWLINE MACRO
        LEA DX, CRLF
        MOV AH, 09H
        INT 21H
ENDM

PRINTSTR MACRO msg
        LEA DX, msg
        MOV AH, 09H
        INT 21H
ENDM
