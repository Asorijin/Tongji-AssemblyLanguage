;-----------------------------------------------------------
; MUL9.ASM
; Print the lower-triangular 9x9 multiplication table.
; Demonstrates:
;   - a CALL/RET procedure (PRINT_ITEM)
;   - saving/restoring the caller's registers in the procedure
;   - a double loop (outer 9..1, inner 1..outer)
; Each item is left-aligned in an 8-character field.
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    A       DB 9
    B       DB 1
    BUF     DB 8 DUP(' '),'$'      ; 8-char field + '$'
    HDR     DB 'The 9mul9 table:',0DH,0AH,'$'
    CRLF    DB 0DH,0AH,'$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, HDR
    MOV AH, 09H
    INT 21H

    MOV A, 9
OUTER:
    MOV B, 1
    MOV CL, A
    XOR CH, CH              ; CX = inner count = A
INNER:
    MOV AL, A
    MOV BL, B
    CALL PRINT_ITEM          ; uses/saves AX,BX,CX,DX,SI,DI
    INC B
    LOOP INNER

    LEA DX, CRLF
    MOV AH, 09H
    INT 21H

    DEC A
    JNZ OUTER

    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; PRINT_ITEM
; Input: AL = row number a, BL = column number b
; Action: format "a*b=product" into a field of 8 characters
;         and print it (left-aligned, trailing spaces).
; The procedure saves and restores ALL registers it uses,
; so the caller's AX/BX/CX/DX/SI/DI are unchanged.
;-----------------------------------------------------------
PRINT_ITEM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV SI, AX              ; SI low byte = a
    MOV DX, BX              ; DL = b

    MOV AX, SI              ; AL = a
    MUL DL                  ; AX = a * b
    MOV BX, AX              ; BX = product

    ; clear the 8-byte field with spaces
    LEA DI, BUF
    MOV CX, 8
    MOV AL, ' '
CLEAR:
    MOV [DI], AL
    INC DI
    LOOP CLEAR

    ; store "a*b=" (a and b are numeric 1..9; convert to ASCII)
    MOV AX, SI
    ADD AL, '0'
    MOV [BUF+0], AL
    MOV BYTE PTR [BUF+1], '*'
    ADD DL, '0'
    MOV [BUF+2], DL
    MOV BYTE PTR [BUF+3], '='

    ; convert product (0..81) to one or two decimal digits
    MOV AX, BX
    MOV CL, 10
    DIV CL                  ; AL = tens, AH = units
    CMP AL, 0
    JE ONE_DIGIT
    ADD AL, '0'
    MOV [BUF+4], AL         ; tens
    ADD AH, '0'
    MOV [BUF+5], AH         ; units
    JMP DO_PRINT
ONE_DIGIT:
    ADD AH, '0'
    MOV [BUF+4], AH         ; only one digit

DO_PRINT:
    LEA DX, BUF
    MOV AH, 09H
    INT 21H

    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_ITEM ENDP

END MAIN
