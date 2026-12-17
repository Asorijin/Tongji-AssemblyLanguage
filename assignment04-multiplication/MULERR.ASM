;-----------------------------------------------------------
; MULERR.ASM
; Check a corrupted 9x9 multiplication table and print the
; positions whose values are wrong.
;
; Data layout: TABLE is 9 rows x 9 columns, row-major,
;              each entry one byte.
; Addressing:  BX = (row-1)*9, SI = (column-1),
;              value = TABLE[BX+SI]
;
; Output:
;   x y
;   1 1     error
;   2 3     error
;   ...
;   accomplish!
;
; Procedures: PRINT_ERROR prints "row column     error".
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    TABLE DB 7,2,3,4,5,6,7,8,9
          DB 2,4,7,8,10,12,14,16,18
          DB 3,6,9,12,15,18,21,24,27
          DB 4,8,12,16,7,24,28,32,36
          DB 5,10,15,20,25,30,35,40,45
          DB 6,12,18,24,30,7,42,48,54
          DB 7,14,21,28,35,42,49,56,63
          DB 8,16,24,32,40,48,56,7,72
          DB 9,18,27,36,45,54,63,72,81
    ROW     DB 1
    COL     DB 1
    HDR     DB 'x y',0DH,0AH,'$'
    ERRTXT  DB '     error',0DH,0AH,'$'
    DONE    DB 'accomplish!',0DH,0AH,'$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, HDR
    MOV AH, 09H
    INT 21H

    MOV ROW, 1
OUTER:
    ; BX = (ROW-1) * 9
    MOV AL, ROW
    DEC AL
    MOV BL, 9
    MUL BL
    MOV BX, AX

    MOV SI, 0
    MOV COL, 1
INNER:
    ; expected = ROW * COL
    MOV AL, ROW
    MUL BYTE PTR COL
    MOV DH, AL              ; save expected value

    ; actual value = TABLE[(row-1)*9 + (col-1)]
    MOV AL, TABLE[BX+SI]
    CMP AL, DH
    JE CORRECT
    CALL PRINT_ERROR

CORRECT:
    INC COL
    INC SI
    CMP COL, 9
    JLE INNER

    INC ROW
    CMP ROW, 9
    JLE OUTER

    LEA DX, DONE
    MOV AH, 09H
    INT 21H

    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; PRINT_ERROR
; Print ROW, a space, COL, five spaces, "error", CR/LF.
; Preserves AX, BX, CX, DX (the caller's working registers).
;-----------------------------------------------------------
PRINT_ERROR PROC
    PUSH AX
    PUSH DX

    MOV AL, ROW
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV DL, ' '
    INT 21H

    MOV AL, COL
    ADD AL, '0'
    MOV DL, AL
    INT 21H

    LEA DX, ERRTXT
    MOV AH, 09H
    INT 21H

    POP DX
    POP AX
    RET
PRINT_ERROR ENDP

END MAIN
