;===========================================================
; MAIN.ASM
; Multi-module calendar: main program + shared data.
; Other modules: INPUT.ASM, CALC.ASM, PRINT.ASM.
; All modules use .MODEL SMALL, so their _TEXT segments are
; combined into one code segment by the linker; calls between
; modules are near (E8), not far (9A).
;===========================================================
.MODEL SMALL
.STACK 1000H

.DATA
        PUBLIC YEAR, MONTH, FIRST, DIM, TOTAL
        PUBLIC PROMPT1, PROMPT2, ERRMSG, CRLF, TWOSPACE, WEEKHDR
        PUBLIC MDAYS, MNPTR

    YEAR      DW 0
    MONTH     DW 0
    FIRST     DW 0
    DIM       DW 0
    TOTAL     DW 0

    PROMPT1   DB 'Please input year (1900-2099): $'
    PROMPT2   DB 'Please input month (1-12): $'
    ERRMSG    DB 0DH,0AH,'Input error!$'
    CRLF      DB 0DH,0AH,'$'
    TWOSPACE  DB '  $'
    WEEKHDR   DB 'Su Mo Tu We Th Fr Sa',0DH,0AH,'$'

    MDAYS     DB 31,28,31,30,31,30,31,31,30,31,30,31

    M0        DB 'January$'
    M1        DB 'February$'
    M2        DB 'March$'
    M3        DB 'April$'
    M4        DB 'May$'
    M5        DB 'June$'
    M6        DB 'July$'
    M7        DB 'August$'
    M8        DB 'September$'
    M9        DB 'October$'
    M10       DB 'November$'
    M11       DB 'December$'
    MNPTR     DW M0,M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11

.CODE
        EXTRN INPUT_DATE:NEAR, CALCULATE:NEAR, PRINT_CALENDAR:NEAR

MAIN PROC
        MOV AX, @DATA
        MOV DS, AX

        CALL INPUT_DATE
        CMP AL, 0
        JE MAIN_EXIT

        MOV YEAR, BX
        MOV MONTH, CX

        CALL CALCULATE
        CALL PRINT_CALENDAR

MAIN_EXIT:
        MOV AX, 4C00H
        INT 21H
MAIN ENDP

END MAIN
