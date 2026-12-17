;-----------------------------------------------------------
; ASCII_LOOP.ASM
; Print lowercase ASCII letters, 13 characters per line.
; Double loop implemented with the LOOP instruction.
; The outer counter CX is saved/restored around the inner loop.
;-----------------------------------------------------------
.MODEL SMALL
.STACK 100H

.DATA
    CUR   DB 'a'        ; current character to print
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 2           ; outer loop: two lines
LINE_LOOP:
    PUSH CX             ; save outer counter (inner loop uses CX)
    MOV CX, 13          ; inner loop: 13 characters per line
CHAR_LOOP:
    MOV DL, CUR         ; character
    MOV AH, 02H         ; DOS: display character in DL
    INT 21H
    INC CUR             ; next character
    MOV DL, ' '         ; separator
    MOV AH, 02H
    INT 21H
    LOOP CHAR_LOOP      ; CX = CX - 1, jump if not zero

    POP CX              ; restore outer counter
    MOV DL, 0DH         ; carriage return
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH         ; line feed
    MOV AH, 02H
    INT 21H
    LOOP LINE_LOOP

    MOV AX, 4C00H
    INT 21H
MAIN ENDP
END MAIN
