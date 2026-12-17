;-----------------------------------------------------------
; SUM.ASM
; 1 + 2 + ... + 100 = 5050
; Demonstrate storing the result in three different places:
;   1) a register (AX)
;   2) a data-segment word (SUM_MEM)
;   3) the stack (PUSH/POP)
; The decimal number is printed by PRINT_AX (divide by 10).
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    SUM_MEM DW 0
    MSG1    DB 'Register: $'
    MSG2    DB 'Memory:   $'
    MSG3    DB 'Stack:    $'
    CRLF    DB 0DH,0AH,'$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; ---------- 1) result in a register (AX) ----------
    XOR AX, AX          ; AX = 0
    MOV CX, 100
SUM_REG:
    ADD AX, CX          ; AX = AX + CX
    LOOP SUM_REG        ; CX = 100..1

    PUSH AX             ; DOS 09H writes AH, so preserve the result
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    POP AX
    CALL PRINT_AX       ; print decimal value in AX
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    ; ---------- 2) result in the data segment ----------
    MOV WORD PTR SUM_MEM, 0
    MOV CX, 100
SUM_MEM_LOOP:
    ADD WORD PTR SUM_MEM, CX   ; add directly into memory
    LOOP SUM_MEM_LOOP

    MOV AX, SUM_MEM     ; load result from memory
    PUSH AX             ; preserve it across DOS 09H
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    POP AX
    CALL PRINT_AX
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    ; ---------- 3) result on the stack ----------
    MOV CX, 100
    XOR AX, AX
    PUSH AX             ; stack accumulator = 0
SUM_STK_LOOP:
    POP AX              ; get current sum from stack
    ADD AX, CX          ; add next number
    PUSH AX             ; store it back on the stack
    LOOP SUM_STK_LOOP
    POP AX              ; final sum = top of stack

    PUSH AX             ; preserve it across DOS 09H
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    POP AX
    CALL PRINT_AX
    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; PRINT_AX: print unsigned AX in decimal, followed by nothing.
; Preserves AX, BX, CX, DX.
; Method: repeatedly divide by 10, push remainders, then pop
; and print digits from most significant to least significant.
;-----------------------------------------------------------
PRINT_AX PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    XOR CX, CX          ; digit counter
    MOV BX, 10
DIV_LOOP:
    XOR DX, DX          ; DX:AX / 10, remainder in DX
    DIV BX
    PUSH DX             ; save remainder
    INC CX
    TEST AX, AX
    JNZ DIV_LOOP        ; repeat until quotient = 0

PRINT_LOOP:
    POP DX
    ADD DL, '0'         ; remainder -> ASCII digit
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
