;===========================================================
; CALC.ASM
; Computes FIRST (weekday of day 1) and DIM (days in month).
; Uses data-segment globals + stack arguments for DAYS_IN_MONTH.
; Uses the SAVEREGS/RESTOREREGS macros.
;===========================================================
.MODEL SMALL
INCLUDE MACROS.INC

EXTRN YEAR:WORD, MONTH:WORD, FIRST:WORD, DIM:WORD
EXTRN TOTAL:WORD, MDAYS:BYTE

.CODE
        PUBLIC CALCULATE

CALCULATE PROC NEAR
        SAVEREGS

        MOV TOTAL, 0
        MOV BX, 1900
CALC_YEAR:
        CMP BX, YEAR
        JAE CALC_YEAR_DONE
        ADD TOTAL, 1
        MOV AX, BX
        CALL IS_LEAP
        XOR AH, AH
        ADD TOTAL, AX
        INC BX
        JMP CALC_YEAR

CALC_YEAR_DONE:
        MOV SI, 1
CALC_MONTH:
        CMP SI, MONTH
        JAE CALC_MONTH_DONE
        PUSH YEAR
        PUSH SI
        CALL DAYS_IN_MONTH
        ADD SP, 4
        ADD TOTAL, AX
        INC SI
        JMP CALC_MONTH

CALC_MONTH_DONE:
        MOV AX, TOTAL
        ADD AX, 1
        XOR DX, DX
        MOV BX, 7
        DIV BX
        MOV FIRST, DX

        PUSH YEAR
        PUSH MONTH
        CALL DAYS_IN_MONTH
        ADD SP, 4
        MOV DIM, AX

        RESTOREREGS
        RET
CALCULATE ENDP

;-----------------------------------------------------------
; IS_LEAP: AX=year, returns AL=1/0. Registers only.
;-----------------------------------------------------------
IS_LEAP PROC NEAR
        PUSH BX
        PUSH CX
        PUSH DX

        MOV BX, AX

        MOV AX, BX
        XOR DX, DX
        MOV CX, 4
        DIV CX
        CMP DX, 0
        JNE IL_NOT_LEAP

        MOV AX, BX
        XOR DX, DX
        MOV CX, 100
        DIV CX
        CMP DX, 0
        JNE IL_YES

        MOV AX, BX
        XOR DX, DX
        MOV CX, 400
        DIV CX
        CMP DX, 0
        JNE IL_NOT_LEAP

IL_YES:
        MOV AL, 1
        JMP IL_DONE
IL_NOT_LEAP:
        XOR AL, AL
IL_DONE:
        POP DX
        POP CX
        POP BX
        RET
IS_LEAP ENDP

;-----------------------------------------------------------
; DAYS_IN_MONTH: stack arguments (YEAR, MONTH).
; Returns AX = days; near [BP+4]=month, [BP+6]=year.
;-----------------------------------------------------------
DAYS_IN_MONTH PROC NEAR
        PUSH BP
        MOV BP, SP
        PUSH BX
        PUSH SI

        MOV BX, [BP+4]
        DEC BX
        MOV AL, MDAYS[BX]
        XOR AH, AH
        MOV SI, AX

        CMP BX, 1
        JNE DIM_DONE
        MOV AX, [BP+6]
        CALL IS_LEAP
        CMP AL, 0
        JE DIM_DONE
        INC SI

DIM_DONE:
        MOV AX, SI
        POP SI
        POP BX
        POP BP
        RET
DAYS_IN_MONTH ENDP

END
