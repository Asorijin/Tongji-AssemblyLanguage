;===========================================================
; INPUT.ASM
; Reads year and month; returns BX=year, CX=month, AL=valid.
; Uses PRINTSTR macro for prompts/errors.
;===========================================================
.MODEL SMALL
INCLUDE MACROS.INC

EXTRN PROMPT1:BYTE, PROMPT2:BYTE, ERRMSG:BYTE

.CODE
        PUBLIC INPUT_DATE

INPUT_DATE PROC NEAR
        PRINTSTR PROMPT1
        CALL READ_NUM
        CMP BX, 1900
        JB IN_ERR
        CMP BX, 2099
        JA IN_ERR
        MOV SI, BX                  ; save year

        PRINTSTR PROMPT2
        CALL READ_NUM
        CMP BX, 1
        JB IN_ERR
        CMP BX, 12
        JA IN_ERR

        MOV CX, BX                  ; month
        MOV BX, SI                  ; year
        MOV AL, 1
        RET

IN_ERR:
        PRINTSTR ERRMSG
        XOR AL, AL
        RET
INPUT_DATE ENDP

;-----------------------------------------------------------
; READ_NUM: read decimal digits until Enter; result in BX.
; Preserves SI (INPUT_DATE stores the year in SI).
;-----------------------------------------------------------
READ_NUM PROC NEAR
        PUSH SI
        XOR BX, BX
RN_READ:
        MOV AH, 01H
        INT 21H
        CMP AL, 0DH
        JE RN_DONE
        CMP AL, '0'
        JB RN_DONE
        CMP AL, '9'
        JA RN_DONE
        SUB AL, '0'
        XOR AH, AH
        MOV SI, AX
        MOV AX, BX
        MOV DX, 10
        MUL DX
        ADD AX, SI
        MOV BX, AX
        JMP RN_READ
RN_DONE:
        POP SI
        RET
READ_NUM ENDP

END
