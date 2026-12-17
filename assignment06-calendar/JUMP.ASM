; Test: a conditional jump whose target is farther than -128..+127.
; MASM 5.0 may automatically extend the conditional jump (invert the
; condition and add a near JMP).  See JUMP.LST for the generated code.
.MODEL SMALL
.CODE
MAIN PROC
        MOV AX, 0
        CMP AX, 0
        JE FAR_LABEL
        DB 200 DUP (90H)        ; 200 NOPs, far beyond a short jump
FAR_LABEL:
        MOV AX, 4C00H
        INT 21H
MAIN ENDP
END MAIN
