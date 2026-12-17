;===========================================================
; CAL.ASM
; Output a month calendar for year 1900..2099, month 1..12.
;
; Two code segments:
;   MAINCODE : main program
;   SUBCODE  : procedures (far calls from MAINCODE)
;
; Parameter passing:
;   - registers : IS_LEAP (AX in, AL out); INPUT_DATE returns
;                 year/month in BX/CX
;   - stack     : DAYS_IN_MONTH(year, month)
;   - data seg. : YEAR/MONTH/FIRST/DIM shared by CALCULATE and
;                 PRINT_CALENDAR
;
; The weekday of 1900-01-01 is Monday (1 with Sunday=0).
; The number of days between 1900 and 2099 can exceed 65535,
; so CALCULATE accumulates day counts modulo 7 (each normal
; year contributes 365 mod 7 = 1; a leap year contributes 2).
;===========================================================
DATA    SEGMENT PARA PUBLIC 'DATA'
    YEAR        DW 0
    MONTH       DW 0
    FIRST       DW 0
    DIM         DW 0
    TOTAL       DW 0

    PROMPT1     DB 'Please input year (1900-2099): $'
    PROMPT2     DB 'Please input month (1-12): $'
    ERRMSG      DB 0DH,0AH,'Input error!$'
    CRLF        DB 0DH,0AH,'$'
    TWOSPACE    DB '  $'
    WEEKHDR     DB 'Su Mo Tu We Th Fr Sa',0DH,0AH,'$'

    MDAYS       DB 31,28,31,30,31,30,31,31,30,31,30,31

    M0          DB 'January$'
    M1          DB 'February$'
    M2          DB 'March$'
    M3          DB 'April$'
    M4          DB 'May$'
    M5          DB 'June$'
    M6          DB 'July$'
    M7          DB 'August$'
    M8          DB 'September$'
    M9          DB 'October$'
    M10         DB 'November$'
    M11         DB 'December$'
    MNPTR       DW M0,M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11
DATA    ENDS

STACK   SEGMENT PARA STACK 'STACK'
        DB 1024 DUP(0)
STACK   ENDS

;===========================================================
MAINCODE SEGMENT PARA PUBLIC 'CODE'
        ASSUME CS:MAINCODE, DS:DATA, SS:STACK
MAIN    PROC FAR
        MOV AX, DATA
        MOV DS, AX

        CALL FAR PTR INPUT_DATE
        CMP AL, 0
        JE MAIN_EXIT

        MOV YEAR, BX
        MOV MONTH, CX

        CALL FAR PTR CALCULATE
        CALL FAR PTR PRINT_CALENDAR

MAIN_EXIT:
        MOV AX, 4C00H
        INT 21H
MAIN    ENDP
MAINCODE ENDS

;===========================================================
SUBCODE SEGMENT PARA PUBLIC 'CODE'
        ASSUME CS:SUBCODE, DS:DATA, SS:STACK

;-----------------------------------------------------------
; INPUT_DATE
; Use registers for results: BX = year, CX = month,
; AL = 1 on success, 0 on error.
;-----------------------------------------------------------
INPUT_DATE PROC FAR
        LEA DX, PROMPT1
        MOV AH, 09H
        INT 21H
        CALL READ_NUM
        CMP BX, 1900
        JB IN_ERR
        CMP BX, 2099
        JA IN_ERR
        MOV SI, BX                  ; save year

        LEA DX, PROMPT2
        MOV AH, 09H
        INT 21H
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
        LEA DX, ERRMSG
        MOV AH, 09H
        INT 21H
        XOR AL, AL
        RET
INPUT_DATE ENDP

;-----------------------------------------------------------
; READ_NUM: read a decimal number from the keyboard into BX
; using INT 21H AH=01H (with echo).  Ends at Enter (0DH).
; Preserves SI (INPUT_DATE keeps the year in SI).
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

;-----------------------------------------------------------
; IS_LEAP: AX = year, returns AL = 1 if leap, 0 otherwise.
; Uses registers only for the parameters.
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
; DAYS_IN_MONTH: stack arguments.
; Caller: PUSH YEAR ; PUSH MONTH ; CALL DAYS_IN_MONTH
;         ADD SP,4
; Returns AX = number of days.  Near call: [BP+4]=month,
; [BP+6]=year.
;-----------------------------------------------------------
DAYS_IN_MONTH PROC NEAR
        PUSH BP
        MOV BP, SP
        PUSH BX
        PUSH SI

        MOV BX, [BP+4]              ; month
        DEC BX
        MOV AL, MDAYS[BX]
        XOR AH, AH
        MOV SI, AX                  ; days so far

        CMP BX, 1                   ; February?
        JNE DIM_DONE
        MOV AX, [BP+6]              ; year
        CALL IS_LEAP
        CMP AL, 0
        JE DIM_DONE
        INC SI                      ; February has 29 days

DIM_DONE:
        MOV AX, SI
        POP SI
        POP BX
        POP BP
        RET
DAYS_IN_MONTH ENDP

;-----------------------------------------------------------
; CALCULATE
; Uses the data segment globals YEAR/MONTH; writes FIRST/DIM.
; Calls IS_LEAP (registers) and DAYS_IN_MONTH (stack).
;-----------------------------------------------------------
CALCULATE PROC FAR
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI

        MOV TOTAL, 0

        ; each year contributes (365 mod 7)=1, leap adds 1 more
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
        ; add full days of the months before MONTH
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
        ; first weekday = (TOTAL + 1) mod 7
        MOV AX, TOTAL
        ADD AX, 1
        XOR DX, DX
        MOV BX, 7
        DIV BX
        MOV FIRST, DX

        ; days in the target month
        PUSH YEAR
        PUSH MONTH
        CALL DAYS_IN_MONTH
        ADD SP, 4
        MOV DIM, AX

        POP SI
        POP DX
        POP CX
        POP BX
        RET
CALCULATE ENDP

;-----------------------------------------------------------
; PRINT_CALENDAR
; Reads YEAR/MONTH/FIRST/DIM from the data segment; outputs
; the month header and day rows.
;-----------------------------------------------------------
PRINT_CALENDAR PROC FAR
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        PUSH SI

        ; blank line after the input
        LEA DX, CRLF
        MOV AH, 09H
        INT 21H

        ; year
        MOV AX, YEAR
        CALL PRINT_NUM

        ; two spaces + month name
        LEA DX, TWOSPACE
        MOV AH, 09H
        INT 21H
        MOV BX, MONTH
        DEC BX
        SHL BX, 1
        MOV DX, MNPTR[BX]
        MOV AH, 09H
        INT 21H

        LEA DX, CRLF
        MOV AH, 09H
        INT 21H

        ; weekday header
        LEA DX, WEEKHDR
        MOV AH, 09H
        INT 21H

        ; leading spaces: FIRST * 3
        MOV CX, FIRST
        JCXZ PC_NO_LEAD
PC_LEAD:
        MOV DL, ' '
        MOV AH, 02H
        INT 21H
        LOOP PC_LEAD
PC_NO_LEAD:

        ; days
        MOV BX, FIRST               ; current column 0..6
        MOV SI, 1
PC_DAY:
        CMP SI, DIM
        JA PC_DAYS_DONE

        MOV AX, SI
        CALL PRINT_DAY

        CMP BX, 6                   ; Saturday?
        JE PC_NEWLINE
        INC BX
        JMP PC_NEXT

PC_NEWLINE:
        LEA DX, CRLF
        MOV AH, 09H
        INT 21H
        XOR BX, BX

PC_NEXT:
        INC SI
        JMP PC_DAY

PC_DAYS_DONE:
        CMP BX, 0                   ; month did not end on Saturday?
        JE PC_END
        LEA DX, CRLF
        MOV AH, 09H
        INT 21H

PC_END:
        POP SI
        POP DX
        POP CX
        POP BX
        POP AX
        RET
PRINT_CALENDAR ENDP

;-----------------------------------------------------------
; PRINT_NUM: print AX in decimal (no leading zeros).
; Preserves AX, BX, CX, DX.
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
; PRINT_DAY: print AX (1..31) as a 3-character field:
;   " d " for 1..9, "dd " for 10..31.
; Preserves AX, BX, DX.
;-----------------------------------------------------------
PRINT_DAY PROC NEAR
        PUSH AX
        PUSH BX
        PUSH DX

        MOV BX, 10
        XOR DX, DX
        DIV BX                      ; AX=quotient (tens), DX=remainder (units)
        MOV BL, DL                  ; save units in BL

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

SUBCODE ENDS
        END MAIN
