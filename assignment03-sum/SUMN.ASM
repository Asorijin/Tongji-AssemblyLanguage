;-----------------------------------------------------------
; SUMN.ASM
; Read n (1..100) from the keyboard with DOS INT 21H AH=01H,
; compute 1 + 2 + ... + n, and print the decimal result.
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    PROMPT  DB 'Please input n (1-100): $'
    CRLF    DB 0DH,0AH,'$'
    ERRMSG  DB 0DH,0AH,'Input error!$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, PROMPT
    MOV AH, 09H
    INT 21H

    ; ---------- read decimal number into BX (AH=01H) ----------
    XOR BX, BX
READ_LOOP:
    MOV AH, 01H         ; keyboard input with echo
    INT 21H
    CMP AL, 0DH         ; Enter?
    JE READ_DONE
    CMP AL, '0'
    JB READ_ERROR
    CMP AL, '9'
    JA READ_ERROR
    SUB AL, '0'
    XOR AH, AH
    MOV SI, AX          ; SI = new digit
    MOV AX, BX
    MOV DX, 10
    MUL DX              ; AX = BX * 10
    ADD AX, SI          ; AX = BX*10 + digit
    MOV BX, AX
    JMP READ_LOOP

READ_DONE:
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    ; ---------- range check: 1 <= n <= 100 ----------
    CMP BX, 1
    JB READ_ERROR
    CMP BX, 100
    JA READ_ERROR

    ; ---------- compute 1 + 2 + ... + n ----------
    XOR AX, AX
    MOV CX, BX
SUM_LOOP:
    ADD AX, CX
    LOOP SUM_LOOP

    CALL PRINT_AX
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H
    JMP EXIT

READ_ERROR:
    LEA DX, ERRMSG
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; PRINT_AX: print unsigned AX in decimal. Preserves registers.
;-----------------------------------------------------------
PRINT_AX PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    XOR CX, CX
    MOV BX, 10
DIV_LOOP:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    TEST AX, AX
    JNZ DIV_LOOP

PRINT_LOOP:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP PRINT_LOOP

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_AX ENDP

END MAIN
