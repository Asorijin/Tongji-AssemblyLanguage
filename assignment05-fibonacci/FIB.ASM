;-----------------------------------------------------------
; FIB.ASM
; Recursive Fibonacci with big integers, n = 1..100
;
; F(0)=0, F(1)=1, F(n)=F(n-1)+F(n-2)
;
; Representation:
;   Each F(k) is stored in RES[k] as 24 decimal digits,
;   little-endian (RES[k][0] is the units digit).
;   F(100) = 354224848179261915075 (21 digits), so 24
;   digits are enough.
;
; Optimization:
;   FLAG[k] = 1 means F(k) has already been computed; the
;   recursive function returns immediately in that case.
;
; Stack:
;   Maximum recursion depth is 100.  Each frame contains
;   the pushed argument (2) + return address (2) + saved
;   BP/BX/CX/DX/SI/DI (12) = 16 bytes, so about 1600 bytes
;   are needed.  We explicitly reserve 1000H = 4096 bytes;
;   the DOS default stack (256 bytes) would overflow.
;-----------------------------------------------------------
.MODEL SMALL
.STACK 1000H

.DATA
    RES     DB 2424 DUP(0)      ; 101 rows * 24 digits
    FLAG    DB 101 DUP(0)       ; 1 = already computed
    N       DW 0
    PROMPT  DB 'Please input n (1-100): $'
    CRLF    DB 0DH,0AH,'$'
    ERRMSG  DB 0DH,0AH,'Input error!$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; F(0)=0, F(1)=1 are seeded directly.
    MOV BYTE PTR [FLAG], 1
    MOV BYTE PTR [FLAG+1], 1
    MOV BYTE PTR [RES+24], 1     ; RES[1][0] = 1

    LEA DX, PROMPT
    MOV AH, 09H
    INT 21H

    ; ---------- read n into BX ----------
    XOR BX, BX
READ_LOOP:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE READ_DONE
    CMP AL, '0'
    JB READ_ERROR
    CMP AL, '9'
    JA READ_ERROR
    SUB AL, '0'
    XOR AH, AH
    MOV SI, AX
    MOV AX, BX
    MOV DX, 10
    MUL DX
    ADD AX, SI
    MOV BX, AX
    JMP READ_LOOP

READ_DONE:
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H
    CMP BX, 1
    JB READ_ERROR
    CMP BX, 100
    JA READ_ERROR
    MOV N, BX

    ; ---------- compute F(n) recursively ----------
    PUSH BX                 ; argument n
    CALL FIB                ; FIB removes its argument with RET 2

    ; ---------- print RES[n] as a decimal number ----------
    MOV AX, N
    MOV CL, 24
    MUL CL                  ; AX = n * 24
    ADD AX, OFFSET RES
    MOV SI, AX
    ADD SI, 23              ; start from the most significant digit
    MOV CX, 24
    XOR BX, BX              ; BX = "a nonzero digit has been printed"
PRINT_LOOP:
    MOV AL, [SI]
    CMP BX, 0
    JNE PRINT_DIGIT
    CMP AL, 0
    JE SKIP_DIGIT
    MOV BX, 1
PRINT_DIGIT:
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
SKIP_DIGIT:
    DEC SI
    LOOP PRINT_LOOP

    CMP BX, 0
    JNE PRINT_NEWLINE
    MOV DL, '0'             ; the value zero (not used for n >= 1)
    MOV AH, 02H
    INT 21H
PRINT_NEWLINE:
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    MOV AX, 4C00H
    INT 21H

READ_ERROR:
    LEA DX, ERRMSG
    MOV AH, 09H
    INT 21H
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; FIB: recursive big-integer Fibonacci
; Input : n on the stack  [BP+4]
; Output: RES[n] filled; FLAG[n] = 1
; The procedure uses AX/BX/CX/DX/SI/DI; all are saved and
; restored around the recursive calls.
;-----------------------------------------------------------
FIB PROC NEAR
    PUSH BP
    MOV BP, SP
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV AX, [BP+4]          ; n
    CMP AX, 1
    JBE FIB_DONE            ; F(0), F(1) already seeded

    ; memoization: if FLAG[n] != 0, return immediately
    MOV BX, OFFSET FLAG
    ADD BX, AX
    CMP BYTE PTR [BX], 0
    JNE FIB_DONE

    ; FIB(n-1)
    MOV AX, [BP+4]
    DEC AX
    PUSH AX
    CALL FIB

    ; FIB(n-2)
    MOV AX, [BP+4]
    SUB AX, 2
    PUSH AX
    CALL FIB

    ; BX -> RES[n], SI -> RES[n-1], DI -> RES[n-2]
    MOV CL, 24
    MOV AX, [BP+4]
    MUL CL
    ADD AX, OFFSET RES
    MOV BX, AX

    MOV AX, [BP+4]
    DEC AX
    MUL CL
    ADD AX, OFFSET RES
    MOV SI, AX

    MOV AX, [BP+4]
    SUB AX, 2
    MUL CL
    ADD AX, OFFSET RES
    MOV DI, AX

    ; add 24 little-endian decimal digits with carry in DL
    MOV CX, 24
    XOR DX, DX
FIB_ADD:
    MOV AL, [SI]
    ADD AL, [DI]
    ADD AL, DL
    MOV DL, 0
    CMP AL, 10
    JB FIB_STORE
    SUB AL, 10
    MOV DL, 1
FIB_STORE:
    MOV [BX], AL
    INC SI
    INC DI
    INC BX
    LOOP FIB_ADD

    ; FLAG[n] = 1
    MOV BX, OFFSET FLAG
    MOV AX, [BP+4]
    ADD BX, AX
    MOV BYTE PTR [BX], 1

FIB_DONE:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP BP
    RET 2                   ; discard the argument n
FIB ENDP

END MAIN
