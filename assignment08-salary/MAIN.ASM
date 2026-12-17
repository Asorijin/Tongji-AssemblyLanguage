;===========================================================
; MAIN.ASM
; Salary calculation: main program.
; Calls BUILD_TABLE (DATA -> 16-byte table rows) and
; PRINT_TABLE (print the 21 rows).
;===========================================================
.MODEL SMALL
.STACK 1000H

.CODE
        EXTRN BUILD_TABLE:NEAR, PRINT_TABLE:NEAR

MAIN PROC
        MOV AX, @DATA
        MOV DS, AX

        CALL BUILD_TABLE
        CALL PRINT_TABLE

        MOV AX, 4C00H
        INT 21H
MAIN ENDP

END MAIN
