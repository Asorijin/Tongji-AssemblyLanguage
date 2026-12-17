; Manual fix for an out-of-range conditional jump:
; invert the condition and jump over a near JMP.
.MODEL SMALL
.CODE
MAIN PROC
        MOV AX, 0
        CMP AX, 0
        JNE SKIP                ; opposite condition
        JMP FAR_LABEL           ; near JMP (E9 rel16)
SKIP:
        DB 200 DUP (90H)
FAR_LABEL:
        MOV AX, 4C00H
        INT 21H
MAIN ENDP
END MAIN
