;===========================================================
; TABLE.ASM
; Builds the table segment and prints it.
;
; Table row layout (16 bytes):
;   +0..3   year (4 characters, copied from YEARS)
;   +4      space
;   +5..8   revenue (dword, binary, copied from REVENUES)
;   +9      space
;   +10..11 employees (word, binary, copied from EMPLOYEES)
;   +12     space
;   +13..14 per-capita income (word, binary, = revenue / employees)
;   +15     space
;
; The per-capita division is DX:AX / employees.  The high word
; of the dword revenue (DX) must NOT be cleared: for revenues
; above 65535 the high word is nonzero, and clearing it would
; produce a wrong (and possibly overflowing) result.
;===========================================================
.MODEL SMALL
        EXTRN YEARS:BYTE, REVENUES:DWORD, EMPLOYEES:WORD, CRLF:BYTE

TABLE   SEGMENT PARA PUBLIC 'TABLE'
        TBL DB 336 DUP(0)           ; 21 rows * 16 bytes
TABLE   ENDS

.CODE
        PUBLIC BUILD_TABLE, PRINT_TABLE

;-----------------------------------------------------------
; BUILD_TABLE
; Fill TBL from YEARS/REVENUES/EMPLOYEES and compute income.
; DS must point to the DATA module; ES is set to TABLE here.
;-----------------------------------------------------------
BUILD_TABLE PROC NEAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI
        PUSH DI
        PUSH BP
        PUSH ES

        MOV AX, TABLE
        MOV ES, AX

        XOR SI, SI                  ; byte offset in YEARS/REVENUES
        XOR BX, BX                  ; byte offset in EMPLOYEES
        XOR DI, DI                  ; byte offset in TBL
        MOV CX, 21

BT_ROW:
        ; year: copy 4 bytes
        MOV AX, WORD PTR YEARS[SI]
        MOV ES:[DI], AX
        MOV AX, WORD PTR YEARS[SI+2]
        MOV ES:[DI+2], AX
        MOV BYTE PTR ES:[DI+4], ' '

        ; revenue: copy dword (low word at +5, high word at +7)
        MOV AX, WORD PTR REVENUES[SI]
        MOV DX, WORD PTR REVENUES[SI+2]
        MOV ES:[DI+5], AX
        MOV ES:[DI+7], DX
        MOV BYTE PTR ES:[DI+9], ' '

        ; employees: copy word at +10
        MOV AX, EMPLOYEES[BX]
        MOV ES:[DI+10], AX
        MOV BYTE PTR ES:[DI+12], ' '

        ; per-capita = revenue / employees
        ; DX:AX = full 32-bit revenue, BP = employee count
        MOV AX, WORD PTR REVENUES[SI]
        MOV DX, WORD PTR REVENUES[SI+2]
        MOV BP, EMPLOYEES[BX]
        DIV BP                      ; quotient in AX, remainder in DX
        MOV ES:[DI+13], AX
        MOV BYTE PTR ES:[DI+15], ' '

        ADD SI, 4
        ADD BX, 2
        ADD DI, 16
        LOOP BT_ROW

        POP ES
        POP BP
        POP DI
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
        RET
BUILD_TABLE ENDP

;-----------------------------------------------------------
; PRINT_TABLE
; Print 21 rows with fixed 14-character columns.
;-----------------------------------------------------------
PRINT_TABLE PROC NEAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI
        PUSH DI
        PUSH BP
        PUSH ES

        MOV AX, TABLE
        MOV ES, AX
        XOR DI, DI
        MOV BP, 21

PT_ROW:
        ; year: 4 characters, then pad to 14
        MOV CX, 4
        MOV SI, DI
PT_YEAR:
        MOV DL, ES:[SI]
        MOV AH, 02H
        INT 21H
        INC SI
        LOOP PT_YEAR

        MOV CX, 10
PT_YEAR_PAD:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H
        LOOP PT_YEAR_PAD

        ; revenue: full dword, pad to 14
        MOV AX, ES:[DI+5]
        MOV DX, ES:[DI+7]
        MOV CX, 14
        CALL PRINT_DWORD_PAD

        ; employees: word, pad to 14
        MOV AX, ES:[DI+10]
        MOV CX, 14
        CALL PRINT_WORD_PAD

        ; income: word, pad to 14 (trailing spaces are invisible)
        MOV AX, ES:[DI+13]
        MOV CX, 14
        CALL PRINT_WORD_PAD

        LEA DX, CRLF
        MOV AH, 09H
        INT 21H

        ADD DI, 16
        DEC BP
        JNZ PT_ROW

        POP ES
        POP BP
        POP DI
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
        RET
PRINT_TABLE ENDP

;-----------------------------------------------------------
; PRINT_WORD_PAD
; Input: AX = value, CX = field width
; Print AX in decimal, then pad with spaces to CX columns.
; Preserves all registers.
;-----------------------------------------------------------
PRINT_WORD_PAD PROC NEAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI
        PUSH DI
        PUSH BP

        MOV BP, CX
        XOR CX, CX
        MOV BX, 10
PW_DIV:
        XOR DX, DX
        DIV BX
        PUSH DX
        INC CX
        TEST AX, AX
        JNZ PW_DIV

        MOV SI, CX                  ; digit count
PW_PRINT:
        POP DX
        ADD DL, '0'
        MOV AH, 02H
        INT 21H
        LOOP PW_PRINT

        MOV CX, BP
        SUB CX, SI
        JC PW_DONE
PW_PAD:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H
        LOOP PW_PAD
PW_DONE:
        POP BP
        POP DI
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
        RET
PRINT_WORD_PAD ENDP

;-----------------------------------------------------------
; PRINT_DWORD_PAD
; Input: DX:AX = 32-bit value, CX = field width
; Divide DX:AX by 10 repeatedly, push remainders, then print
; digits from high to low and pad to CX columns.
; Preserves all registers.
;-----------------------------------------------------------
PRINT_DWORD_PAD PROC NEAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI
        PUSH DI
        PUSH BP

        MOV BP, CX                  ; field width
        MOV BX, 10
        XOR CX, CX                  ; digit count

PD_DIV:
        MOV SI, AX                  ; save low word
        MOV DI, DX                  ; save high word

        MOV AX, DI
        XOR DX, DX
        DIV BX                      ; AX = high/10, DX = high%10
        MOV DI, AX                  ; quotient high

        MOV AX, SI                  ; low word
        DIV BX                      ; DX:AX / 10, remainder in DX
        PUSH DX                     ; decimal digit
        INC CX

        MOV DX, DI                  ; next high word
        MOV SI, AX                  ; low quotient
        OR SI, DI
        JNZ PD_DIV

        MOV SI, CX                  ; digit count
PD_PRINT:
        POP DX
        ADD DL, '0'
        MOV AH, 02H
        INT 21H
        LOOP PD_PRINT

        MOV CX, BP
        SUB CX, SI
        JC PD_DONE
PD_PAD:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H
        LOOP PD_PAD
PD_DONE:
        POP BP
        POP DI
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
        RET
PRINT_DWORD_PAD ENDP

END
