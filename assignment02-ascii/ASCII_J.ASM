;-----------------------------------------------------------
; ASCII_JCC.ASM
; Same output as ASCII_LOOP.ASM, but all loops are built with
; conditional jump instructions (DEC + JNZ), not LOOP.
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    CUR   DB 'a'
    LINES DB 2           ; number of lines
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

LINE_LOOP:
    MOV CX, 13          ; 13 characters per line
CHAR_LOOP:
    MOV DL, CUR
    MOV AH, 02H
    INT 21H
    INC CUR
    MOV DL, ' '
    MOV AH, 02H
    INT 21H

    DEC CX
    JNZ CHAR_LOOP       ; conditional jump, no LOOP

    MOV DL, 0DH
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH
    MOV AH, 02H
    INT 21H

    DEC LINES
    JNZ LINE_LOOP

    MOV AX, 4C00H
    INT 21H
MAIN ENDP
END MAIN
