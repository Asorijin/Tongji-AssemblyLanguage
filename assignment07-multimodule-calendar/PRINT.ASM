;===========================================================
; PRINT.ASM
; Prints the calendar from YEAR/MONTH/FIRST/DIM.
; Uses NEWLINE/PRINTSTR macros and local PRINT_NUM/PRINT_DAY.
;===========================================================
.MODEL SMALL
INCLUDE MACROS.INC

EXTRN YEAR:WORD, MONTH:WORD, FIRST:WORD, DIM:WORD
EXTRN CRLF:BYTE, TWOSPACE:BYTE, WEEKHDR:BYTE, MNPTR:WORD

.CODE
        PUBLIC PRINT_CALENDAR

PRINT_CALENDAR PROC NEAR
        SAVEREGS

        NEWLINE                     ; blank line after input

        MOV AX, YEAR
        CALL PRINT_NUM
        PRINTSTR TWOSPACE

        MOV BX, MONTH
        DEC BX
        SHL BX, 1
        MOV DX, MNPTR[BX]
        MOV AH, 09H
        INT 21H

        NEWLINE
        PRINTSTR WEEKHDR

        MOV CX, FIRST
        JCXZ PC_NO_LEAD
PC_LEAD:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H
        LOOP PC_LEAD
PC_NO_LEAD:

        MOV BX, FIRST
        MOV SI, 1
PC_DAY:
        CMP SI, DIM
        JA PC_DAYS_DONE

        MOV AX, SI
        CALL PRINT_DAY

        CMP BX, 6
        JE PC_NEWLINE
        INC BX
        JMP PC_NEXT

PC_NEWLINE:
        NEWLINE
        XOR BX, BX

PC_NEXT:
        INC SI
        JMP PC_DAY

PC_DAYS_DONE:
        CMP BX, 0
        JE PC_END
        NEWLINE

PC_END:
        RESTOREREGS
        RET
PRINT_CALENDAR ENDP

;-----------------------------------------------------------
; PRINT_NUM: print AX in decimal; preserves AX/BX/CX/DX.
;-----------------------------------------------------------
PRINT_NUM PROC NEAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX

        XOR CX, CX
        MOV BX, 10
PN_DIV:
        XOR DX, DX
        DIV BX
        PUSH DX
        INC CX
        TEST AX, AX
        JNZ PN_DIV

PN_OUT:
        POP DX
        ADD DL, '0'
        MOV AH, 02H
        INT 21H
        LOOP PN_OUT

        POP DX
        POP CX
        POP BX
        POP AX
        RET
PRINT_NUM ENDP

;-----------------------------------------------------------
; PRINT_DAY: print AX (1..31) as a 3-character field.
; DIV BX (16-bit) leaves remainder in DX, not AH.
;-----------------------------------------------------------
PRINT_DAY PROC NEAR
        PUSH AX
        PUSH BX
        PUSH DX

        MOV BX, 10
        XOR DX, DX
        DIV BX
        MOV BL, DL                  ; units digit

        CMP AL, 0
        JE PD_ONE_DIGIT
        ADD AL, '0'
        MOV DL, AL
        MOV AH, 02H
        INT 21H
        JMP PD_UNITS

PD_ONE_DIGIT:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H

PD_UNITS:
        MOV DL, BL
        ADD DL, '0'
        MOV AH, 02H
        INT 21H

        MOV DL, ' '
        MOV AH, 02H
        INT 21H

        POP DX
        POP BX
        POP AX
        RET
PRINT_DAY ENDP

END
